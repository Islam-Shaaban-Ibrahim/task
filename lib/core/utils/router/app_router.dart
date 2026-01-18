import 'package:flutter/material.dart';
import 'package:task/core/presentation/screens/splash_screen.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/auth/presentation/screens/email_verification_screen.dart';
import 'package:task/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:task/features/auth/presentation/screens/login_screen.dart';
import 'package:task/features/auth/presentation/screens/register_screen.dart';
import 'package:task/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:task/features/home/presentation/screens/home_screen.dart';
import 'package:task/features/profile/presentation/screens/profile_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => LoginScreen(email: settings.arguments as String?),
        );
      case AppRoutes.verifyEmail:
        return MaterialPageRoute(
          builder: (_) =>
              EmailVerificationScreen(user: settings.arguments as UserEntity),
        );
      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case AppRoutes.resetPassword:
        return MaterialPageRoute(
          builder: (_) =>
              ResetPasswordScreen(email: settings.arguments as String),
        );
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(user: settings.arguments as UserEntity),
        );
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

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
