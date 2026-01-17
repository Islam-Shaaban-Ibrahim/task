import 'package:flutter/material.dart';
import 'package:task/core/screens/splash_screen.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/presentation/screens/email_verification_screen.dart';
import 'package:task/features/auth/presentation/screens/register_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case AppRoutes.verifyEmail:
        return MaterialPageRoute(
          builder: (_) =>
              EmailVerificationScreen(user: settings.arguments as UserEntity),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('No Page Found'))),
        );
    }
  }
}

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String profile = '/profile';
}
