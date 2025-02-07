import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';

InputBorder _border = OutlineInputBorder(
  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
  borderSide: const BorderSide(width: 1),
);

class AppTheme {
  static final lightTheme = ThemeData(
    inputDecorationTheme: InputDecorationTheme(
      border: _border,
      errorBorder: _border,
      disabledBorder: _border,
      enabledBorder: _border,
    ),
    appBarTheme: const AppBarTheme(
      scrolledUnderElevation: 0.0,
      backgroundColor: Colors.white,
    ),
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: const Color(0xff009ef6),
  );

  static final darkTheme = ThemeData(
      appBarTheme: const AppBarTheme(
        scrolledUnderElevation: 0.0,
        backgroundColor: Colors.black,
      ),
      useMaterial3: true,
      brightness: Brightness.dark,
      colorSchemeSeed: const Color(0xff009ef6));
}
