// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import 'report_tile.dart';

typedef BrowseReportsLoader =
    Future<List<ReportCard>> Function({
      ReportKind? kind,
      String? query,
      String? category,
    });

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key, this.loadReports});

  final BrowseReportsLoader? loadReports;

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  static const _categories = [
    'Bottle',
    'Keys',
    'Wallet',
    'Bag',
    'Phone',
    'Audio',
    'Eyewear',
  ];

  final _search = TextEditingController();
  ReportKind? _kind;
  String? _category;
  late Future<List<ReportCard>> _reports;

  @override
  void initState() {
    super.initState();
    _reports = _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<List<ReportCard>> _load() {
    final loader =
        widget.loadReports ??
        ({ReportKind? kind, String? query, String? category}) =>
            client.report.browse(kind: kind, query: query, category: category);
    return loader(
      kind: _kind,
      query: _search.text.trim(),
      category: _category,
    );
  }

  void _refresh() => setState(() => _reports = _load());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  constraints.maxWidth > 700 ? 36 : 22,
                  14,
                  constraints.maxWidth > 700 ? 36 : 22,
                  8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Community board',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Search recent lost and found reports.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _search,
                      textInputAction: TextInputAction.search,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _refresh(),
                      decoration: InputDecoration(
                        hintText: 'Search item, color, or area',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_search.text.isNotEmpty)
                              IconButton(
                                tooltip: 'Clear search',
                                onPressed: () {
                                  _search.clear();
                                  _refresh();
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                            IconButton(
                              tooltip: 'Search',
                              onPressed: _refresh,
                              icon: const Icon(Icons.arrow_forward_rounded),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _filterChip('All', null),
                          const SizedBox(width: 8),
                          _filterChip('Lost', ReportKind.lost),
                          const SizedBox(width: 8),
                          _filterChip('Found', ReportKind.found),
                          const SizedBox(width: 12),
                          for (final category in _categories) ...[
                            FilterChip(
                              label: Text(category),
                              selected: _category == category,
                              onSelected: (selected) {
                                setState(() {
                                  _category = selected ? category : null;
                                  _reports = _load();
                                });
                              },
                            ),
                            const SizedBox(width: 6),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<ReportCard>>(
                  future: _reports,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return _empty(
                        context,
                        'Could not load reports',
                        'Check your connection and try again.',
                        onRetry: _refresh,
                      );
                    }
                    final reports = snapshot.data ?? const <ReportCard>[];
                    if (reports.isEmpty) {
                      return _empty(
                        context,
                        'No reports yet',
                        'Try another search, or be the first to add a report.',
                        onRetry: _refresh,
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () async => _refresh(),
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
                        itemCount: reports.length,
                        itemBuilder: (context, index) => ReportTile(
                          report: reports[index],
                        ),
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
  }

  Widget _filterChip(String label, ReportKind? kind) => FilterChip(
    label: Text(label),
    selected: _kind == kind,
    onSelected: (_) {
      setState(() {
        _kind = kind;
        _reports = _load();
      });
    },
  );

  Widget _empty(
    BuildContext context,
    String title,
    String description, {
    required VoidCallback onRetry,
  }) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.travel_explore_rounded, size: 42),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 7),
          Text(description, textAlign: TextAlign.center),
          const SizedBox(height: 10),
          TextButton(onPressed: onRetry, child: const Text('Refresh')),
        ],
      ),
    ),
  );
}
