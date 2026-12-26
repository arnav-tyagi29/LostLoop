// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import 'contact_thread_screen.dart';
import 'ownership_screen.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key, this.loadRequests});

  final Future<List<ContactCard>> Function()? loadRequests;

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  late Future<List<ContactCard>> _requests;

  @override
  void initState() {
    super.initState();
    _requests = _load();
  }

  Future<List<ContactCard>> _load() =>
      (widget.loadRequests ?? () => client.contact.listMine())();

  void _refresh() => setState(() => _requests = _load());

  Future<void> _respond(ContactCard request, bool accept) async {
    String? proofDetail;
    try {
      proofDetail = await client.report.getProofDetail(request.reportId);
    } catch (_) {
      proofDetail = null;
    }
    if (!mounted) return;

    final replyController = TextEditingController();
    final reply = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          accept ? 'Accept contact request' : 'Decline contact request',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              accept
                  ? 'You can include a note or verification question before opening chat.'
                  : 'Optional note explaining why this does not match:',
            ),
            if (proofDetail != null && proofDetail.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFECEFE7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Your private proof note: $proofDetail',
                  style: Theme.of(dialogContext).textTheme.bodySmall,
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: replyController,
              minLines: 2,
              maxLines: 4,
              maxLength: 500,
              decoration: InputDecoration(
                hintText: accept
                    ? 'e.g. Happy to confirm—where did we last see it?'
                    : 'Optional reply',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, replyController.text.trim()),
            child: Text(accept ? 'Accept' : 'Decline'),
          ),
        ],
      ),
    );
    replyController.dispose();
    if (reply == null || !mounted) return;

    try {
      await client.contact.respond(
        requestId: request.id,
        accept: accept,
        reply: reply,
      );
      _refresh();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    }
  }

  Future<void> _openThread(ContactCard request) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => ContactThreadScreen(request: request)),
    );
    if (mounted) _refresh();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                constraints.maxWidth > 700 ? 36 : 22,
                18,
                constraints.maxWidth > 700 ? 36 : 22,
                14,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your updates',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Contact requests and replies stay inside LostLoop.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Refresh updates',
                    onPressed: _refresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => const OwnershipScreen(),
                      ),
                    ),
                    child: const Text('My claims'),
                  ),
                  IconButton(
                    tooltip: 'Ownership notifications',
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) =>
                            const OwnershipScreen(notifications: true),
                      ),
                    ),
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FutureBuilder<List<ContactCard>>(
                future: _requests,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return _empty(context, 'Could not load requests', _refresh);
                  }
                  final requests = snapshot.data ?? const <ContactCard>[];
                  if (requests.isEmpty) {
                    return _empty(
                      context,
                      'No updates yet',
                      _refresh,
                      detail:
                          'When someone reaches out about an item, the request will appear here.',
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async => _refresh(),
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                      itemCount: requests.length,
                      itemBuilder: (context, index) =>
                          _requestCard(context, requests[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _requestCard(BuildContext context, ContactCard request) {
    final pending = request.status == ContactStatus.pending;
    final accepted = request.status == ContactStatus.accepted;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E6DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                request.isIncoming
                    ? Icons.mark_email_unread_outlined
                    : Icons.outgoing_mail,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  request.isIncoming
                      ? 'About your ${request.reportTitle}'
                      : request.reportTitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _statusChip(context, request.status),
            ],
          ),
          const SizedBox(height: 11),
          Text(request.message, style: Theme.of(context).textTheme.bodyMedium),
          if (request.reply case final reply?) ...[
            const SizedBox(height: 10),
            Text(
              'Reply: $reply',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          if (pending && request.isIncoming) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => _respond(request, false),
                  child: const Text('Decline'),
                ),
                FilledButton(
                  onPressed: () => _respond(request, true),
                  child: const Text('Accept request'),
                ),
              ],
            ),
          ] else if (accepted) ...[
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => _openThread(request),
              icon: const Icon(Icons.forum_outlined, size: 18),
              label: const Text('Open chat'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _statusChip(BuildContext context, ContactStatus status) {
    final (label, bg, fg) = switch (status) {
      ContactStatus.pending => (
        'PENDING',
        const Color(0xFFF3ECD7),
        const Color(0xFF6B4F00),
      ),
      ContactStatus.accepted => (
        'ACCEPTED',
        const Color(0xFFDFEFE4),
        const Color(0xFF1D5C3B),
      ),
      ContactStatus.declined => (
        'DECLINED',
        const Color(0xFFECEAE2),
        const Color(0xFF5A625D),
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _empty(
    BuildContext context,
    String title,
    VoidCallback onRetry, {
    String detail = 'Check your connection and try again.',
  }) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.notifications_none_rounded, size: 44),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(detail, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: const Text('Refresh')),
        ],
      ),
    ),
  );
}
