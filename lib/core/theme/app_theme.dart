import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/text_theme.dart';

class AppTheme {
  static final lightTheme =
      ThemeData(useMaterial3: true, brightness: Brightness.light, colorSchemeSeed: const Color(0xff009ef6), textTheme: AppTextTheme.light);

  static final darkTheme =
      ThemeData(useMaterial3: true, brightness: Brightness.dark, colorSchemeSeed: const Color(0xff009ef6), textTheme: AppTextTheme.dark);
}
