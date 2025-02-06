import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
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
