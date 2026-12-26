// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';

class OwnershipScreen extends StatefulWidget {
  const OwnershipScreen({
    super.key,
    this.reportId,
    this.finder = false,
    this.notifications = false,
  });
  final int? reportId;
  final bool finder;
  final bool notifications;

  @override
  State<OwnershipScreen> createState() => _OwnershipScreenState();
}

class _OwnershipScreenState extends State<OwnershipScreen> {
  List<OwnershipView> claims = [];
  List<OwnershipTimelineEntry> entries = [];
  List<VerificationQuestion> questions = [];
  List<TextEditingController> answers = [];
  final explanation = TextEditingController();
  final evidence = TextEditingController();
  bool loading = true;
  bool busy = false;
  String? error;

  bool get submitting => widget.reportId != null && !widget.finder;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      if (widget.notifications) {
        final result = await client.ownership.notifications();
        if (mounted) entries = result;
      } else if (submitting) {
        final qs = await client.ownership.questions(widget.reportId!);
        if (!mounted) return;
        for (final c in answers) {
          c.dispose();
        }
        questions = qs;
        answers = [for (final _ in qs) TextEditingController()];
      } else {
        final result = widget.finder
            ? await client.ownership.forFinder(widget.reportId!)
            : await client.ownership.mine();
        if (!mounted) return;
        claims = result;
      }
    } catch (e) {
      if (mounted) error = e.toString();
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    for (final c in answers) {
      c.dispose();
    }
    explanation.dispose();
    evidence.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() operation) async {
    setState(() => busy = true);
    try {
      await operation();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Saved successfully.')));
      if (submitting) {
        Navigator.pop(context);
      } else {
        await _load();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _submit() => _run(() async {
    await client.ownership.submit(
      reportId: widget.reportId!,
      answers: [for (final c in answers) c.text],
      explanation: explanation.text,
      evidence: evidence.text,
    );
  });

  Future<void> _seedDemo() async {
    try {
      final id = await client.ownership.seedDemo();
      if (!mounted) return;
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => OwnershipScreen(reportId: id, finder: true),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> _action(OwnershipView claim, String action) async {
    final note = TextEditingController();
    bool characteristics = claim.characteristicPoints > 0;
    bool supporting = claim.evidencePoints > 0;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialog) => AlertDialog(
          title: Text(
            action == 'return'
                ? 'Confirm physical handover?'
                : 'Confirm $action',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (action == 'review' ||
                    action == 'approve' ||
                    action == 'flag' ||
                    action == 'request' ||
                    action == 'reject')
                  TextField(
                    controller: note,
                    maxLength: 1000,
                    decoration: InputDecoration(
                      labelText: action == 'request'
                          ? 'Information to request'
                          : 'Private review note',
                    ),
                  ),
                if (action == 'review' || action == 'approve') ...[
                  CheckboxListTile(
                    title: const Text(
                      'Verified distinguishing characteristics',
                    ),
                    value: characteristics,
                    onChanged: (v) =>
                        setDialog(() => characteristics = v ?? false),
                  ),
                  CheckboxListTile(
                    title: const Text(
                      'Reviewed and verified supporting evidence',
                    ),
                    value: supporting,
                    onChanged: (v) => setDialog(() => supporting = v ?? false),
                  ),
                ],
                if (action == 'return')
                  const Text(
                    'Confirm only after the item has been handed over.',
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
    final message = note.text;
    note.dispose();
    if (confirmed != true || !mounted) return;
    await _run(() async {
      await client.ownership.review(
        claimId: claim.id,
        action: action,
        notes: action == 'request' ? null : message,
        requestMessage: action == 'request' ? message : null,
        verifiedCharacteristics: characteristics,
        verifiedEvidence: supporting,
      );
    });
  }

  Future<void> _respond(OwnershipView claim) async {
    final controllers = [
      for (final a in claim.answers) TextEditingController(text: a),
    ];
    final exp = TextEditingController(text: claim.explanation);
    final ev = TextEditingController(text: claim.evidence);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Provide additional information'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(claim.requestMessage ?? 'Update your answers.'),
              for (var i = 0; i < controllers.length; i++)
                TextField(
                  controller: controllers[i],
                  maxLength: 200,
                  decoration: InputDecoration(
                    labelText: claim.questions[i].question,
                  ),
                ),
              TextField(
                controller: exp,
                maxLength: 1000,
                decoration: const InputDecoration(
                  labelText: 'Ownership explanation',
                ),
              ),
              TextField(
                controller: ev,
                maxLength: 1000,
                decoration: const InputDecoration(
                  labelText: 'Evidence description',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Send'),
          ),
        ],
      ),
    );
    final a = [for (final c in controllers) c.text];
    final e = exp.text;
    final v = ev.text;
    for (final c in [...controllers, exp, ev]) {
      c.dispose();
    }
    if (ok == true && mounted) {
      await _run(() async {
        await client.ownership.respond(
          claimId: claim.id,
          answers: a,
          explanation: e,
          evidence: v,
        );
      });
    }
  }

  Future<void> _timeline(OwnershipView claim) async {
    try {
      final entries = await client.ownership.timeline(claim.id);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Recovery timeline'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final e in entries)
                  ListTile(
                    title: Text(e.action),
                    subtitle: Text(e.createdAt.toLocal().toString()),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Widget _claimCard(OwnershipView c) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(c.reportTitle, style: Theme.of(context).textTheme.titleLarge),
          Text('Claim #${c.id} · ${c.status.name}'),
          if (widget.finder) ...[
            const SizedBox(height: 8),
            Text(
              '${c.score}/100 · ${c.score < 40
                  ? 'Insufficient supporting evidence'
                  : c.score < 70
                  ? 'Additional review recommended'
                  : 'Strong supporting evidence — manual approval required'}',
            ),
            Text(
              'Verification ${c.verificationPoints} · Characteristics ${c.characteristicPoints} · Evidence ${c.evidencePoints}',
            ),
            if (c.pendingReview)
              const Text('Some evidence awaits manual verification.'),
            if (c.flagged) const Text('Flagged for review'),
          ],
          for (var i = 0; i < c.questions.length; i++)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${c.questions[i].question}\nSubmitted: ${c.answers[i]}'
                '${widget.finder ? '\nExpected: ${c.questions[i].expectedAnswer}' : ''}',
              ),
            ),
          if (c.explanation != null) Text('Explanation: ${c.explanation}'),
          if (c.evidence != null) Text('Evidence description: ${c.evidence}'),
          if (c.reviewNotes != null) Text('Private notes: ${c.reviewNotes}'),
          if (c.requestMessage != null)
            Text('Information requested: ${c.requestMessage}'),
          Wrap(
            spacing: 8,
            children: [
              TextButton(
                onPressed: () => _timeline(c),
                child: const Text('Timeline'),
              ),
              if (widget.finder)
                for (final action in switch (c.status) {
                  OwnershipStatus.pending ||
                  OwnershipStatus.paused ||
                  OwnershipStatus.disputed => ['review'],
                  OwnershipStatus.underReview => [
                    'request',
                    'approve',
                    'reject',
                    'flag',
                    'dispute',
                  ],
                  OwnershipStatus.approved => ['return', 'dispute'],
                  _ => <String>[],
                })
                  OutlinedButton(
                    onPressed: busy ? null : () => _action(c, action),
                    child: Text(
                      action == 'return' ? 'Confirm returned' : action,
                    ),
                  ),
              if (!widget.finder &&
                  c.status == OwnershipStatus.verificationRequested)
                FilledButton(
                  onPressed: () => _respond(c),
                  child: const Text('Respond'),
                ),
              if (!widget.finder &&
                  {
                    OwnershipStatus.rejected,
                    OwnershipStatus.paused,
                    OwnershipStatus.approved,
                  }.contains(c.status))
                TextButton(
                  onPressed: () => _run(() async {
                    await client.ownership.dispute(c.id);
                  }),
                  child: const Text('Dispute'),
                ),
            ],
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        widget.notifications
            ? 'Ownership notifications'
            : submitting
            ? 'Claim found item'
            : widget.finder
            ? 'Review competing claims'
            : 'My claims',
      ),
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : error != null
            ? Center(
                child: TextButton(
                  onPressed: _load,
                  child: const Text('Could not load claims. Retry'),
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (widget.finder)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Item similarity does not establish ownership. Review the private answers and supporting evidence before returning this item.',
                      ),
                    ),
                  if (widget.notifications) ...[
                    if (entries.isEmpty)
                      const Text('No ownership notifications yet.'),
                    for (final e in entries)
                      ListTile(
                        title: Text(e.action),
                        subtitle: Text(e.createdAt.toLocal().toString()),
                      ),
                  ] else ...[
                    if (widget.reportId == null)
                      OutlinedButton(
                        onPressed: _seedDemo,
                        child: const Text('Load development demo'),
                      ),
                    if (submitting) ...[
                      const Text(
                        'Answer the finder’s questions using details only the owner would know.',
                      ),
                      for (var i = 0; i < questions.length; i++)
                        TextField(
                          controller: answers[i],
                          maxLength: 200,
                          decoration: InputDecoration(
                            labelText: questions[i].question,
                          ),
                        ),
                      TextField(
                        controller: explanation,
                        maxLength: 1000,
                        decoration: const InputDecoration(
                          labelText: 'Ownership explanation (optional)',
                        ),
                      ),
                      TextField(
                        controller: evidence,
                        maxLength: 1000,
                        decoration: const InputDecoration(
                          labelText: 'Evidence description (optional)',
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: busy ? null : _submit,
                        child: const Text('Submit claim'),
                      ),
                    ] else if (claims.isEmpty)
                      const Text('No claims yet.')
                    else
                      for (final c in claims) _claimCard(c),
                  ],
                ],
              ),
      ),
    ),
  );
}
