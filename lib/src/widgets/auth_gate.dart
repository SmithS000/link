import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:link/src/layout/main_layout.dart';
import 'package:link/src/provider/auth_provider.dart';
import 'package:link/src/screens/auth/login_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {

        // App still checking auth state
        if (!auth.isInitialized) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        //show loading overlay
        if (auth.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        //Auth state
        return auth.isLoggedIn
            ? const MainLayout()
            : const LoginPage();
      },
    );
  }
}