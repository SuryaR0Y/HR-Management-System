import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';

InputBorder _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
    borderSide: const BorderSide(width: 1));

AppBarTheme _appBar(Color color) =>
    AppBarTheme(scrolledUnderElevation: 0.0, backgroundColor: color);

class AppTheme {
  static final lightTheme = ThemeData(
    appBarTheme: _appBar(Colors.white),
    inputDecorationTheme: InputDecorationTheme(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      border: _border,
      errorBorder: _border,
      disabledBorder: _border,
      enabledBorder: _border,
    ),
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: const Color(0xff009ef6),
  );

  static final darkTheme = ThemeData(
      appBarTheme: _appBar(Colors.black),
      inputDecorationTheme: InputDecorationTheme(
        border: _border,
        errorBorder: _border,
        disabledBorder: _border,
        enabledBorder: _border,
      ),
      useMaterial3: true,
      brightness: Brightness.dark,
      colorSchemeSeed: const Color(0xff009ef6));
}
