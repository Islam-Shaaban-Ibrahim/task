import 'package:flutter/material.dart';
import 'package:task/core/theming/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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
