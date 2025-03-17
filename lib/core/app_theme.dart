import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';

InputBorder _border = InputBorder.none;

AppBarTheme _appBar(Color color) =>
    AppBarTheme(scrolledUnderElevation: 0.0, backgroundColor: color);

class AppTheme {
  static final lightTheme = ThemeData(
    appBarTheme: _appBar(Colors.white),
    inputDecorationTheme: InputDecorationTheme(
      // fillColor: Colors.amber,
      // filled: true,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      border: _border,
      errorBorder: _border,
      disabledBorder: _border,
      enabledBorder: _border,
      
    ),
    useMaterial3: true,
    brightness: Brightness.light,
     colorScheme: const ColorScheme(brightness: Brightness.light, primary: Color.fromARGB(255, 246, 246, 246), onPrimary: Colors.grey, secondary: Colors.black, onSecondary: Colors.black, error: Colors.red, onError: Colors.red, surface: Colors.white, onSurface: Colors.white),
     fontFamily: "Poppins"
     //colorSchemeSeed: const Color(0xff009ef6),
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


