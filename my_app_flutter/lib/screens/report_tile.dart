// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import 'ownership_screen.dart';

class ReportTile extends StatelessWidget {
  const ReportTile({
    super.key,
    required this.report,
    this.onFindMatches,
    this.onStatusChanged,
  });

  final ReportCard report;
  final VoidCallback? onFindMatches;
  final Future<void> Function(ReportStatus status)? onStatusChanged;

  bool get _isLost => report.kind == ReportKind.lost;
  ReportStatus get _status => report.status ?? ReportStatus.active;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final metaParts = <String>[
      report.category,
      if (report.color?.isNotEmpty ?? false) report.color!,
      if (report.locationLabel?.isNotEmpty ?? false) report.locationLabel!,
      if (report.occurredAt case final occurred?) _shortDate(occurred),
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E6DF)),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _openDetails(context),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _photoThumb(report.photoUrl, 76),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              report.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(width: 7),
                          _kindChip(
                            context,
                            _isLost ? 'LOST' : 'FOUND',
                            _isLost,
                          ),
                          if (_status != ReportStatus.active) ...[
                            const SizedBox(width: 5),
                            _statusBadge(context, _status),
                          ],
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        report.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        metaParts.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (onFindMatches != null)
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (_status == ReportStatus.active)
                              TextButton.icon(
                                onPressed: onFindMatches,
                                icon: const Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 17,
                                ),
                                label: const Text('Find AI matches'),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  minimumSize: const Size(0, 36),
                                ),
                              ),
                            if (!_isLost)
                              TextButton(
                                onPressed: () =>
                                    Navigator.of(context).push<void>(
                                      MaterialPageRoute(
                                        builder: (_) => OwnershipScreen(
                                          reportId: report.id,
                                          finder: true,
                                        ),
                                      ),
                                    ),
                                child: const Text('Review claims'),
                              ),
                            if (onStatusChanged != null)
                              PopupMenuButton<ReportStatus>(
                                tooltip: 'Update status',
                                onSelected: (status) =>
                                    onStatusChanged?.call(status),
                                itemBuilder: (context) => [
                                  if (_isLost &&
                                      _status != ReportStatus.returned)
                                    const PopupMenuItem(
                                      value: ReportStatus.returned,
                                      child: Text('Mark as returned'),
                                    ),
                                  if (_status != ReportStatus.closed)
                                    const PopupMenuItem(
                                      value: ReportStatus.closed,
                                      child: Text('Close report'),
                                    ),
                                  if (_status != ReportStatus.active)
                                    const PopupMenuItem(
                                      value: ReportStatus.active,
                                      child: Text('Reopen report'),
                                    ),
                                ],
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 6,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.more_horiz_rounded,
                                        size: 18,
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Manage',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                              color:
                                                  colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        )
                      else if (_status == ReportStatus.active)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: () => _contactReporter(context),
                            icon: const Icon(
                              Icons.chat_bubble_outline_rounded,
                              size: 17,
                            ),
                            label: const Text('Contact reporter'),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              minimumSize: const Size(0, 36),
                            ),
                          ),
                        ),
                      if (onFindMatches == null &&
                          !_isLost &&
                          _status == ReportStatus.active)
                        TextButton(
                          onPressed: () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) =>
                                  OwnershipScreen(reportId: report.id),
                            ),
                          ),
                          child: const Text('Claim this item'),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _photoThumb(String? url, double size) => Container(
    width: size,
    height: size,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: const Color(0xFFE8EEE8),
      borderRadius: BorderRadius.circular(16),
    ),
    child: url == null
        ? const Icon(Icons.inventory_2_outlined, color: Color(0xFF245C4B))
        : Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(
              Icons.inventory_2_outlined,
              color: Color(0xFF245C4B),
            ),
          ),
  );

  Widget _kindChip(BuildContext context, String label, bool isLost) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isLost ? const Color(0xFFF1EADC) : const Color(0xFFE6F0E9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: const Color(0xFF245C4B),
            fontWeight: FontWeight.w800,
            letterSpacing: .4,
            fontSize: 9,
          ),
        ),
      );

  Widget _statusBadge(BuildContext context, ReportStatus status) {
    final (label, bg, fg) = switch (status) {
      ReportStatus.returned => (
        'RETURNED',
        const Color(0xFFDFEFE4),
        const Color(0xFF1D5C3B),
      ),
      ReportStatus.closed => (
        'CLOSED',
        const Color(0xFFECEAE2),
        const Color(0xFF5A625D),
      ),
      ReportStatus.active => (
        'ACTIVE',
        const Color(0xFFE6F0E9),
        const Color(0xFF245C4B),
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
          letterSpacing: .4,
          fontSize: 9,
        ),
      ),
    );
  }

  String _shortDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}';
  }

  Future<void> _openDetails(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (report.photoUrl != null) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        report.photoUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: const Color(0xFFE8EEE8),
                          child: const Icon(
                            Icons.inventory_2_outlined,
                            size: 40,
                            color: Color(0xFF245C4B),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  children: [
                    _kindChip(
                      sheetContext,
                      _isLost ? 'LOST' : 'FOUND',
                      _isLost,
                    ),
                    const SizedBox(width: 8),
                    _statusBadge(sheetContext, _status),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  report.title,
                  style: Theme.of(sheetContext).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  report.description,
                  style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _infoChip(Icons.category_outlined, report.category),
                    if (report.color?.isNotEmpty ?? false)
                      _infoChip(Icons.palette_outlined, report.color!),
                    if (report.locationLabel?.isNotEmpty ?? false)
                      _infoChip(
                        Icons.place_outlined,
                        report.locationLabel!,
                      ),
                    if (report.occurredAt case final occurred?)
                      _infoChip(
                        Icons.calendar_today_outlined,
                        _shortDate(occurred),
                      ),
                  ],
                ),
                if (report.aiAttributes != null &&
                    report.aiAttributes!.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    'AI-extracted details',
                    style: Theme.of(sheetContext).textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final entry in report.aiAttributes!.entries.take(5))
                        Chip(
                          label: Text('${entry.key}: ${entry.value}'),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                if (onFindMatches != null && _status == ReportStatus.active)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        onFindMatches?.call();
                      },
                      icon: const Icon(Icons.auto_awesome_rounded),
                      label: const Text('Find AI matches'),
                    ),
                  )
                else if (onFindMatches == null &&
                    _status == ReportStatus.active)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        _contactReporter(context);
                      },
                      icon: const Icon(Icons.chat_bubble_outline_rounded),
                      label: const Text('Contact reporter'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) => Chip(
    avatar: Icon(icon, size: 16),
    label: Text(label),
    visualDensity: VisualDensity.compact,
  );

  Future<void> _contactReporter(BuildContext context) async {
    final controller = TextEditingController();
    final message = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Send a contact request'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('About “${report.title}”'),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              minLines: 3,
              maxLines: 5,
              maxLength: 500,
              decoration: const InputDecoration(
                hintText:
                    'Share a detail that helps confirm ownership or where it was found.',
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
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: const Text('Send request'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (message == null || !context.mounted) return;
    if (message.trim().length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least 8 characters.')),
      );
      return;
    }
    try {
      await client.contact.send(reportId: report.id, message: message);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contact request sent. Track replies in Updates.'),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    }
  }
}
