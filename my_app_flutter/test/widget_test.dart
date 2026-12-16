// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app/screens/app_shell.dart';
import 'package:my_app/screens/match_screen.dart';
import 'package:my_app/screens/report_form_screen.dart';
import 'package:my_app_client/my_app_client.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget buildTestShell({
    Future<List<ReportCard>> Function()? myReports,
    Future<List<ReportCard>> Function({
      ReportKind? kind,
      String? query,
      String? category,
    })?
    browseReports,
    Future<List<ContactCard>> Function()? updates,
  }) => MaterialApp(
    home: AppShell(
      homeLoadMyReports: myReports ?? () async => const [],
      browseLoadReports:
          browseReports ?? ({kind, query, category}) async => const [],
      updatesLoadRequests: updates ?? () async => const [],
    ),
  );

  testWidgets('home shows LostLoop welcome, report choices, and empty state', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestShell());
    await tester.pumpAndSettle();

    expect(find.text('LostLoop'), findsOneWidget);
    expect(find.text('I lost something'), findsOneWidget);
    expect(find.text('I found an item'), findsOneWidget);
    expect(find.text('Nothing in the loop yet'), findsOneWidget);
  });

  testWidgets('bottom navigation opens browse and updates screens', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestShell());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Community board'), findsOneWidget);
    expect(find.text('No reports yet'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Your updates'), findsOneWidget);
    expect(find.text('No updates yet'), findsOneWidget);
  });

  testWidgets('match screen renders AI disclaimer and suggestion score', (
    tester,
  ) async {
    final sourceReport = ReportCard(
      id: 1,
      kind: ReportKind.lost,
      title: 'Blue bottle',
      description: 'Insulated steel water bottle',
      category: 'Bottle',
      createdAt: DateTime.utc(2026, 12, 16),
      status: ReportStatus.active,
    );
    final candidate = ReportCard(
      id: 2,
      kind: ReportKind.found,
      title: 'Navy water flask',
      description: 'Found near library bench',
      category: 'Bottle',
      createdAt: DateTime.utc(2026, 12, 16),
      status: ReportStatus.active,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: MatchScreen(
          report: sourceReport,
          loadSuggestions: (_, {bool forceRefresh = false}) async => [
            MatchSuggestion(
              report: candidate,
              score: 0.84,
              explanation:
                  'Both reports are for bottle. This is only a suggestion.',
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.textContaining('AI matches are suggestions, not proof of ownership'),
      findsOneWidget,
    );
    expect(find.text('84% similarity'), findsOneWidget);
    expect(find.text('Navy water flask'), findsOneWidget);
  });

  testWidgets('report form shows AI helper, photo picker, and proof detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ReportFormScreen(kind: ReportKind.lost)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Report a lost item'), findsOneWidget);
    expect(find.text('Add a photo (optional)'), findsOneWidget);
    expect(find.text('AI improve description'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('Private verification detail (optional)'), findsOneWidget);
  });
}
