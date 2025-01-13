import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/app_colors.dart';

class AppTheme {
  static final lightTheme = ThemeData(
      cardColor: AppColors.secondaryBackgroundColor,
      appBarTheme:
          const AppBarTheme(backgroundColor: AppColors.backgroundColor),
      scaffoldBackgroundColor: AppColors.backgroundColor,
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          iconSize: 22,
          foregroundColor: AppColors.backgroundColor,
          backgroundColor: AppColors.activeColor),
      iconTheme: const IconThemeData(color: AppColors.iconColor),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.activeColor,
              elevation: 0,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.zero)))));

  static final darkTheme = ThemeData();
}
