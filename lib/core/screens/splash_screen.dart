import 'package:flutter/material.dart';
import 'package:task/core/router/app_router.dart';
import 'package:task/core/theming/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.register);
    });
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
