// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/app_shell.dart';
import 'screens/sign_in_screen.dart';

const _forest = Color(0xFF245C4B);
const _paper = Color(0xFFF7F5EF);
const _ink = Color(0xFF18231F);
const _citrus = Color(0xFFF0BC59);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const LostLoopApp());
}

class LostLoopApp extends StatelessWidget {
  const LostLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: _forest,
          brightness: Brightness.light,
        ).copyWith(
          primary: _forest,
          onPrimary: Colors.white,
          secondary: _citrus,
          onSecondary: _ink,
          surface: _paper,
          onSurface: _ink,
        );

    return MaterialApp(
      title: 'LostLoop AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _paper,
        textTheme: GoogleFonts.dmSansTextTheme(
          ThemeData.light().textTheme,
        ).apply(bodyColor: _ink, displayColor: _ink),
        appBarTheme: const AppBarTheme(
          backgroundColor: _paper,
          foregroundColor: _ink,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: _paper,
          indicatorColor: _forest.withValues(alpha: 0.12),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            );
          }),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: SignInScreen(
        child: AppShell(
          onSignOut: () => client.auth.signOutDevice(),
        ),
      ),
    );
  }
}
