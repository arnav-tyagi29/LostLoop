// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import 'browse_screen.dart';
import 'home_screen.dart';
import 'match_screen.dart';
import 'report_form_screen.dart';
import 'updates_screen.dart';

const _forest = Color(0xFF245C4B);
const _ink = Color(0xFF18231F);
const _muted = Color(0xFF68736D);

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.onSignOut,
    this.homeLoadMyReports,
    this.browseLoadReports,
    this.updatesLoadRequests,
  });

  final Future<void> Function()? onSignOut;
  final Future<List<ReportCard>> Function()? homeLoadMyReports;
  final BrowseReportsLoader? browseLoadReports;
  final Future<List<ContactCard>> Function()? updatesLoadRequests;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  int _refreshKey = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _BrandHeader(onSignOut: widget.onSignOut),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  HomeScreen(
                    key: ValueKey('home-$_refreshKey'),
                    onBrowseTap: () => _selectTab(1),
                    onCreateReport: _openCreateReport,
                    onMatchesTap: _openMatches,
                    loadMyReports: widget.homeLoadMyReports,
                  ),
                  BrowseScreen(
                    key: ValueKey('browse-$_refreshKey'),
                    loadReports: widget.browseLoadReports,
                  ),
                  UpdatesScreen(
                    key: ValueKey('updates-$_refreshKey'),
                    loadRequests: widget.updatesLoadRequests,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            selectedIcon: Icon(Icons.travel_explore_rounded),
            label: 'Browse',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_none_rounded),
            selectedIcon: Icon(Icons.notifications_rounded),
            label: 'Updates',
          ),
        ],
      ),
    );
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  Future<void> _openCreateReport(ReportKind kind) async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => ReportFormScreen(kind: kind)),
    );
    if (created == true && mounted) {
      setState(() => _refreshKey++);
    }
  }

  Future<void> _openMatches(ReportCard report) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => MatchScreen(report: report)),
    );
    if (mounted) {
      setState(() => _refreshKey++);
    }
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({this.onSignOut});

  final Future<void> Function()? onSignOut;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 14, 16, 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _forest,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.loop_rounded,
              color: Colors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 11),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LostLoop',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: _ink,
                ),
              ),
              Text(
                'GOOD THINGS FIND THEIR WAY',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: _muted,
                  fontSize: 9,
                  letterSpacing: 1.05,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Spacer(),
          PopupMenuButton<String>(
            tooltip: 'Account options',
            onSelected: (value) async {
              if (value == 'signOut') await onSignOut?.call();
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'signOut',
                child: Row(
                  children: [
                    Icon(Icons.logout_rounded, size: 18),
                    SizedBox(width: 10),
                    Text('Sign out'),
                  ],
                ),
              ),
            ],
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE4E2DA)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: _forest,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
