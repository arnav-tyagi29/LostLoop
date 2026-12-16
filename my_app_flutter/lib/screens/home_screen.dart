// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../client.dart';
import 'report_tile.dart';

const _forest = Color(0xFF245C4B);
const _ink = Color(0xFF18231F);
const _muted = Color(0xFF68736D);
const _citrus = Color(0xFFF0BC59);

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onBrowseTap,
    required this.onCreateReport,
    required this.onMatchesTap,
    this.loadMyReports,
    this.onUpdateStatus,
  });

  final VoidCallback onBrowseTap;
  final ValueChanged<ReportKind> onCreateReport;
  final ValueChanged<ReportCard> onMatchesTap;
  final Future<List<ReportCard>> Function()? loadMyReports;
  final Future<void> Function(ReportCard report, ReportStatus status)?
  onUpdateStatus;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<ReportCard>> _reportsFuture;
  bool _showAll = false;

  @override
  void initState() {
    super.initState();
    _reportsFuture = _load();
  }

  Future<List<ReportCard>> _load() =>
      (widget.loadMyReports ?? () => client.report.mine())();

  void _refresh() {
    setState(() {
      _reportsFuture = _load();
    });
  }

  Future<void> _updateStatus(ReportCard report, ReportStatus status) async {
    try {
      if (widget.onUpdateStatus != null) {
        await widget.onUpdateStatus!(report, status);
      } else {
        await client.report.updateStatus(report.id, status);
      }
      if (!mounted) return;
      final label = switch (status) {
        ReportStatus.returned => 'Marked as returned.',
        ReportStatus.closed => 'Report closed.',
        ReportStatus.active => 'Report reopened.',
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(label)),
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

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth > 700 ? 36.0 : 22.0;
        return RefreshIndicator(
          onRefresh: () async => _refresh(),
          child: CustomScrollView(
            key: const PageStorageKey('home'),
            slivers: [
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        20,
                        horizontalPadding,
                        32,
                      ),
                      child: FutureBuilder<List<ReportCard>>(
                        future: _reportsFuture,
                        builder: (context, snapshot) {
                          final reports = snapshot.data ?? const <ReportCard>[];
                          final activeReports = reports
                              .where(
                                (r) =>
                                    (r.status ?? ReportStatus.active) ==
                                    ReportStatus.active,
                              )
                              .toList();
                          final latestActive = activeReports.isNotEmpty
                              ? activeReports.first
                              : null;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'A GOOD FIND\nSTARTS HERE.',
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color: _forest,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.55,
                                      height: 1.45,
                                    ),
                              ),
                              const SizedBox(height: 13),
                              Text(
                                'Bring lost things\nback around.',
                                style: GoogleFonts.playfairDisplay(
                                  color: _ink,
                                  fontSize: constraints.maxWidth < 390
                                      ? 35
                                      : 42,
                                  fontWeight: FontWeight.w600,
                                  height: 1.04,
                                  letterSpacing: -1.25,
                                ),
                              ),
                              const SizedBox(height: 13),
                              Text(
                                'Share a few details. LostLoop looks for the little clues that connect lost and found items.',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: _muted,
                                      height: 1.5,
                                    ),
                              ),
                              const SizedBox(height: 23),
                              _SmartMatchCard(
                                hasActiveReport: latestActive != null,
                                reportTitle: latestActive?.title,
                                onTap: () {
                                  if (latestActive != null) {
                                    widget.onMatchesTap(latestActive);
                                  } else {
                                    widget.onBrowseTap();
                                  }
                                },
                              ),
                              const SizedBox(height: 28),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'MAKE A REPORT',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                color: _forest,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 1.25,
                                              ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          'Start the loop',
                                          style: GoogleFonts.playfairDisplay(
                                            color: _ink,
                                            fontSize: 27,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: widget.onBrowseTap,
                                    icon: const Icon(
                                      Icons.arrow_forward_rounded,
                                    ),
                                    label: const Text('Browse'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              LayoutBuilder(
                                builder: (context, actionConstraints) {
                                  final isWide =
                                      actionConstraints.maxWidth > 540;
                                  final lost = _ReportActionCard(
                                    icon: Icons.search_off_rounded,
                                    title: 'I lost something',
                                    subtitle:
                                        'Tell the community what is missing',
                                    accent: const Color(0xFFECE7D8),
                                    onTap: () =>
                                        widget.onCreateReport(ReportKind.lost),
                                  );
                                  final found = _ReportActionCard(
                                    icon: Icons.back_hand_outlined,
                                    title: 'I found an item',
                                    subtitle: 'Help a neighbor get it back',
                                    accent: const Color(0xFFE4EEE8),
                                    onTap: () =>
                                        widget.onCreateReport(ReportKind.found),
                                  );
                                  if (isWide) {
                                    return Row(
                                      children: [
                                        Expanded(child: lost),
                                        const SizedBox(width: 12),
                                        Expanded(child: found),
                                      ],
                                    );
                                  }
                                  return Column(
                                    children: [
                                      lost,
                                      const SizedBox(height: 11),
                                      found,
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(height: 31),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'YOUR ACTIVITY',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                            color: _forest,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.25,
                                          ),
                                    ),
                                  ),
                                  if (reports.length > 3)
                                    TextButton(
                                      onPressed: () =>
                                          setState(() => _showAll = !_showAll),
                                      child: Text(
                                        _showAll
                                            ? 'Show fewer'
                                            : 'View all (${reports.length})',
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting)
                                const LinearProgressIndicator()
                              else if (snapshot.hasError)
                                _ErrorActivityCard(onRetry: _refresh)
                              else if (reports.isEmpty)
                                const _EmptyActivityCard()
                              else
                                Column(
                                  children: [
                                    for (final report
                                        in _showAll ? reports : reports.take(3))
                                      ReportTile(
                                        report: report,
                                        onFindMatches: () =>
                                            widget.onMatchesTap(report),
                                        onStatusChanged: (status) =>
                                            _updateStatus(report, status),
                                      ),
                                  ],
                                ),
                              const SizedBox(height: 20),
                              Center(
                                child: Text(
                                  'A community-powered way back home.',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: _muted,
                                        fontStyle: FontStyle.italic,
                                      ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SmartMatchCard extends StatelessWidget {
  const _SmartMatchCard({
    required this.hasActiveReport,
    required this.reportTitle,
    required this.onTap,
  });

  final bool hasActiveReport;
  final String? reportTitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _forest,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned(
              right: -24,
              top: -27,
              child: Icon(
                Icons.hub_rounded,
                size: 170,
                color: Colors.white.withValues(alpha: 0.055),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(21),
              child: Row(
                children: [
                  Container(
                    width: 47,
                    height: 47,
                    decoration: BoxDecoration(
                      color: _citrus,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: _ink,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SMART MATCHING',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: _citrus,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.15,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hasActiveReport
                              ? 'Check AI match suggestions for “$reportTitle”.'
                              : 'Small details can make a big connection.',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportActionCard extends StatelessWidget {
  const _ReportActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 93),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE8E6DF)),
          ),
          child: Row(
            children: [
              Container(
                width: 47,
                height: 47,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: _forest, size: 23),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: _ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: _muted,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyActivityCard extends StatelessWidget {
  const _EmptyActivityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEEECE4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.inventory_2_outlined,
              color: _forest,
              size: 22,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nothing in the loop yet',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: _ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Your reports and possible matches will show up here.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _muted,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorActivityCard extends StatelessWidget {
  const _ErrorActivityCard({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEEECE4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_rounded, color: _forest),
          const SizedBox(width: 12),
          const Expanded(child: Text('Could not load your reports.')),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
