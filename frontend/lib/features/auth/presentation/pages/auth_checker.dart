import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/auth/presentation/pages/login_page.dart';
import 'package:bachelorspoint/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthenticationChecker extends StatefulWidget {
  const AuthenticationChecker({super.key});

  @override
  State<AuthenticationChecker> createState() => _AuthenticationCheckerState();
}

class _AuthenticationCheckerState extends State<AuthenticationChecker> {
  @override
  void initState() {
    super.initState();
    // Check auth on startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthProvider>().checkAuth();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    // For now, if we have a user, go to Home. Otherwise, go to Login.
    // In a more complex app, we might handle 'WelcomePage' and 'Onboarding' here too.
    if (authProvider.user != null) {
      return const HomePage();
    } else {
      return const LoginPage();
    }
  }
}