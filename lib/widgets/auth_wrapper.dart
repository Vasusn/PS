import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';
import '../modules/auth/login/login_screen.dart';
import '../modules/dashboard/home_screen.dart';

/// Wrapper widget that determines which screen to show based on authentication state
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, UserProvider>(
      builder: (context, authProvider, userProvider, _) {
        // Check if user is authenticated
        if (authProvider.user != null) {
          // Load user profile if not already loaded
          if (userProvider.currentUser == null && !userProvider.isLoading) {
            // Use stream to keep user data in sync
            WidgetsBinding.instance.addPostFrameCallback((_) {
              userProvider.streamUserProfile(authProvider.user!.uid);
            });
          }
          
          // User is logged in, show home screen
          return const HomeScreen();
        } else {
          // Clear user data when logged out
          if (userProvider.currentUser != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              userProvider.clearUserData();
            });
          }
          
          // User is not logged in, show login screen
          return const LoginScreen();
        }
      },
    );
  }
}
