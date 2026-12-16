// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    setState(() {
      _isSignedIn = client.auth.isAuthenticated;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return _isSignedIn
        ? widget.child
        : Scaffold(
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) => Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.loop_rounded,
                              color: Colors.white,
                              size: 29,
                            ),
                          ),
                          const SizedBox(height: 34),
                          Text(
                            'A GOOD FIND\nSTARTS HERE.',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                  height: 1.5,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Find the things\nthat matter.',
                            style: GoogleFonts.playfairDisplay(
                              color: colors.onSurface,
                              fontSize: constraints.maxWidth < 390 ? 38 : 44,
                              fontWeight: FontWeight.w600,
                              height: 1.04,
                              letterSpacing: -1.2,
                            ),
                          ),
                          const SizedBox(height: 13),
                          Text(
                            'Sign in to report an item, explore your community board, and follow possible matches.',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: colors.onSurfaceVariant,
                                  height: 1.5,
                                ),
                          ),
                          const SizedBox(height: 26),
                          SignInWidget(
                            client: client,
                            onAuthenticated: () {
                              context.showSnackBar(
                                message: 'You are signed in.',
                                backgroundColor: colors.primaryContainer,
                                foregroundColor: colors.onPrimaryContainer,
                              );
                            },
                            onError: (error) {
                              context.showSnackBar(
                                message: 'Sign in failed: $error',
                                backgroundColor: colors.errorContainer,
                                foregroundColor: colors.onErrorContainer,
                              );
                            },
                          ),
                          const SizedBox(height: 18),
                          Center(
                            child: Text(
                              'A community-powered way back home.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: colors.onSurfaceVariant,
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
            ),
          );
  }
}

extension on BuildContext {
  void showSnackBar({
    required String message,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: foregroundColor)),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
