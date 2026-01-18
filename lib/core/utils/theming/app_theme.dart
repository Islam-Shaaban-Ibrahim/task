import 'package:flutter/material.dart';
import 'package:task/core/utils/theming/app_colors.dart';

class MyAppTheme {
  static ThemeData mainTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: ColorsManager.whiteColor),
      backgroundColor: ColorsManager.primaryColor,
      centerTitle: true,
    ),
    scaffoldBackgroundColor: ColorsManager.whiteColor,

    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontWeight: FontWeight.w700,
        color: ColorsManager.primaryColor,
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w700,
        color: ColorsManager.blackColor,
      ),
      titleSmall: TextStyle(
        fontWeight: FontWeight.w700,

        color: ColorsManager.whiteColor,
      ),
    ),
  );
}
