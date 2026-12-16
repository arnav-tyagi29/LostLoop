// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  late Future<List<ContactCard>> _requests;

  @override
  void initState() {
    super.initState();
    _requests = client.contact.listMine();
  }

  void _refresh() => setState(() => _requests = client.contact.listMine());

  Future<void> _respond(ContactCard request, bool accept) async {
    try {
      await client.contact.respond(
        requestId: request.id,
        accept: accept,
        reply: '',
      );
      _refresh();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your updates',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Contact requests and replies stay inside LostLoop.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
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
          ],
        ],
      ),
    );
  }

  Widget _statusChip(BuildContext context, ContactStatus status) {
    final label = switch (status) {
      ContactStatus.pending => 'PENDING',
      ContactStatus.accepted => 'ACCEPTED',
      ContactStatus.declined => 'DECLINED',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFE7),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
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
