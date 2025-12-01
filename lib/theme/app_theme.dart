import 'package:flutter/material.dart';
import 'package:online_groceries_store/color/app_colors.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.green),
    scaffoldBackgroundColor: AppColors.white,
    splashColor: Colors.transparent
  );

  static final ThemeData dark = ThemeData(
      colorScheme: ColorScheme.dark(primary: AppColors.white),
      scaffoldBackgroundColor: AppColors.black
  );
}