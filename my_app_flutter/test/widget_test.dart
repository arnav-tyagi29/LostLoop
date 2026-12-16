// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app/screens/app_shell.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('home shows the LostLoop welcome and report choices', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AppShell()));

    expect(find.text('LostLoop'), findsOneWidget);
    expect(find.text('I lost something'), findsOneWidget);
    expect(find.text('I found an item'), findsOneWidget);
    expect(find.text('Nothing in the loop yet'), findsOneWidget);
  });

  testWidgets('bottom navigation opens browse and updates empty states', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AppShell()));

    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Find something familiar.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Your loop starts here.'), findsOneWidget);
  });
}
