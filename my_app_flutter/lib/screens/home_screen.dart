// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _forest = Color(0xFF245C4B);
const _paper = Color(0xFFF7F5EF);
const _ink = Color(0xFF18231F);
const _muted = Color(0xFF68736D);
const _citrus = Color(0xFFF0BC59);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onBrowseTap});

  final VoidCallback onBrowseTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth > 700 ? 36.0 : 22.0;
        return CustomScrollView(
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
                    child: Column(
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
                            fontSize: constraints.maxWidth < 390 ? 35 : 42,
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
                        _SmartMatchCard(onBrowseTap: onBrowseTap),
                        const SizedBox(height: 28),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                              onPressed: onBrowseTap,
                              icon: const Icon(Icons.arrow_forward_rounded),
                              label: const Text('Browse'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, actionConstraints) {
                            final isWide = actionConstraints.maxWidth > 540;
                            final lost = _ReportActionCard(
                              icon: Icons.search_off_rounded,
                              title: 'I lost something',
                              subtitle: 'Tell the community what is missing',
                              accent: const Color(0xFFECE7D8),
                              onTap: () => _showReportChoice(context, 'lost'),
                            );
                            final found = _ReportActionCard(
                              icon: Icons.back_hand_outlined,
                              title: 'I found an item',
                              subtitle: 'Help a neighbor get it back',
                              accent: const Color(0xFFE4EEE8),
                              onTap: () => _showReportChoice(context, 'found'),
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
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color: _forest,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.25,
                                    ),
                              ),
                            ),
                            const _ActivityCount(label: 'Reports', count: '0'),
                            const SizedBox(width: 16),
                            const _ActivityCount(label: 'Matches', count: '0'),
                          ],
                        ),
                        const SizedBox(height: 13),
                        const _EmptyActivityCard(),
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
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showReportChoice(BuildContext context, String kind) async {
    final isLost = kind == 'lost';
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: _paper,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isLost ? 'Report a lost item' : 'Report a found item',
                style: GoogleFonts.playfairDisplay(
                  color: _ink,
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'The guided report form is the next part of the build. Your item details and photo will be kept together when it is ready.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: _muted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 19),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Got it'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SmartMatchCard extends StatelessWidget {
  const _SmartMatchCard({required this.onBrowseTap});

  final VoidCallback onBrowseTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _forest,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onBrowseTap,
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
                          'Small details can make a big connection.',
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

class _ActivityCount extends StatelessWidget {
  const _ActivityCount({required this.label, required this.count});

  final String label;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: _ink,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: _muted),
        ),
      ],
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
