import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task/core/utils/constants.dart';
import 'package:task/core/utils/di/service_locator.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/storage/secure_storage.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/core/data/models/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    handleNavigation();
  }

  void handleNavigation() async {
    final storage = serviceLocator<SecureStorage>();
    final token = await storage.get(CacheConstants.tokenKey);

    if (token == null && mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    } else {
      final json = await storage.get(CacheConstants.user);
      if (json != null && mounted) {
        final user = UserModel.fromJson(jsonDecode(json)).toEntity;
        if (user.isVerified) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.home,
            (route) => false,
            arguments: user,
          );
        } else {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.login,
            (route) => false,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,

      body: Center(
        child: Text(
          'RoleMate',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 25),
        ),
      ),
    );
  }
}
