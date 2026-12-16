// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import 'report_tile.dart';

typedef MatchSuggestionsLoader =
    Future<List<MatchSuggestion>> Function(
      int reportId, {
      bool forceRefresh,
    });

class MatchScreen extends StatefulWidget {
  const MatchScreen({
    super.key,
    required this.report,
    this.loadSuggestions,
  });

  final ReportCard report;
  final MatchSuggestionsLoader? loadSuggestions;

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  late Future<List<MatchSuggestion>> _suggestions;

  @override
  void initState() {
    super.initState();
    _suggestions = _load();
  }

  Future<List<MatchSuggestion>> _load({bool forceRefresh = false}) {
    final loader =
        widget.loadSuggestions ??
        (int reportId, {bool forceRefresh = false}) => client.match.suggestions(
          reportId,
          forceRefresh: forceRefresh,
        );
    return loader(widget.report.id, forceRefresh: forceRefresh);
  }

  void _refresh({bool forceRefresh = true}) =>
      setState(() => _suggestions = _load(forceRefresh: forceRefresh));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Possible matches'),
      actions: [
        IconButton(
          tooltip: 'Refresh matches',
          onPressed: () => _refresh(forceRefresh: true),
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: FutureBuilder<List<MatchSuggestion>>(
          future: _suggestions,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return _empty(
                context,
                'Could not load matches',
                () => _refresh(forceRefresh: true),
              );
            }
            final matches = snapshot.data ?? const <MatchSuggestion>[];
            if (matches.isEmpty) {
              return _empty(
                context,
                'No likely matches yet',
                () => _refresh(forceRefresh: true),
                detail:
                    'New reports can appear later. Check back as the community adds items.',
              );
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8E6DF)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.inventory_2_outlined, size: 19),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Matching against your ${widget.report.kind.name} report: ${widget.report.title}',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEFE7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline_rounded, size: 19),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'AI matches are suggestions, not proof of ownership. Compare the details and confirm privately with the reporter.',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                for (final suggestion in matches)
                  _matchCard(context, suggestion),
              ],
            );
          },
        ),
      ),
    ),
  );

  Widget _matchCard(BuildContext context, MatchSuggestion suggestion) =>
      Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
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
                const Icon(Icons.auto_awesome_rounded, size: 18),
                const SizedBox(width: 8),
                Text(
                  '${(suggestion.score * 100).round()}% similarity',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ReportTile(report: suggestion.report),
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
              child: Text(
                suggestion.explanation,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      );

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
          const Icon(Icons.hub_outlined, size: 44),
          const SizedBox(height: 14),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(detail, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: const Text('Check again')),
        ],
      ),
    ),
  );
}
