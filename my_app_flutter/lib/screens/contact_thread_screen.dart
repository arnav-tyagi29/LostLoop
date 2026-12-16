// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';

const _forest = Color(0xFF245C4B);

class ContactThreadScreen extends StatefulWidget {
  const ContactThreadScreen({
    super.key,
    required this.request,
  });

  final ContactCard request;

  @override
  State<ContactThreadScreen> createState() => _ContactThreadScreenState();
}

class _ContactThreadScreenState extends State<ContactThreadScreen> {
  final _composer = TextEditingController();
  late Future<List<ContactMessageCard>> _messages;
  bool _sending = false;
  late ReportStatus _reportStatus;

  @override
  void initState() {
    super.initState();
    _reportStatus = widget.request.reportStatus ?? ReportStatus.active;
    _messages = client.contact.listMessages(widget.request.id);
  }

  @override
  void dispose() {
    _composer.dispose();
    super.dispose();
  }

  void _refresh() {
    setState(() {
      _messages = client.contact.listMessages(widget.request.id);
    });
  }

  Future<void> _send() async {
    final text = _composer.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await client.contact.sendMessage(
        requestId: widget.request.id,
        message: text,
      );
      _composer.clear();
      _refresh();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _markReturned() async {
    try {
      await client.report.updateStatus(
        widget.request.reportId,
        ReportStatus.returned,
      );
      if (!mounted) return;
      setState(() => _reportStatus = ReportStatus.returned);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item marked as returned!')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.request.reportTitle),
        actions: [
          if (widget.request.isIncoming && _reportStatus == ReportStatus.active)
            TextButton.icon(
              onPressed: _markReturned,
              icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
              label: const Text('Mark returned'),
            ),
          IconButton(
            tooltip: 'Refresh messages',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFECEFE7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.request.isIncoming
                          ? 'Initial contact request'
                          : 'Your initial request',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _forest,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(widget.request.message),
                    if (widget.request.reply case final reply?) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Reply: $reply',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<ContactMessageCard>>(
                  future: _messages,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: TextButton(
                          onPressed: _refresh,
                          child: const Text('Could not load messages. Retry'),
                        ),
                      );
                    }
                    final messages =
                        snapshot.data ?? const <ContactMessageCard>[];
                    if (messages.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'No follow-up messages yet. Coordinate verification or meetup details privately here.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        return Align(
                          alignment: msg.isMine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 460),
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: msg.isMine ? _forest : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: msg.isMine
                                  ? null
                                  : Border.all(color: const Color(0xFFE8E6DF)),
                            ),
                            child: Text(
                              msg.message,
                              style: TextStyle(
                                color: msg.isMine
                                    ? Colors.white
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _composer,
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _send(),
                          decoration: const InputDecoration(
                            hintText: 'Write a message…',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: _sending ? null : _send,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(52, 52),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: _sending
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
