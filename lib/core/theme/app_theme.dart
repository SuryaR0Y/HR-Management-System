import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorPalette.appWhite,
    appBarTheme: _appBar,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: _elevatedButtonThemeData,
    fontFamily: "Poppins",
  );
}

InputBorder _border = InputBorder.none;

AppBarTheme _appBar = const AppBarTheme(
    scrolledUnderElevation: 0.0, backgroundColor: ColorPalette.appWhite);

InputDecorationTheme _inputDecorationTheme = InputDecorationTheme(
  floatingLabelBehavior: FloatingLabelBehavior.never,
  border: _border,
  errorBorder: _border,
  disabledBorder: _border,
  enabledBorder: _border,
  contentPadding: const EdgeInsets.all(AppConstants.spacing15),
);

ElevatedButtonThemeData _elevatedButtonThemeData =
    const ElevatedButtonThemeData(
  style: ButtonStyle(
    backgroundColor: WidgetStatePropertyAll(ColorPalette.appBlack),
    elevation: WidgetStatePropertyAll(0),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(AppConstants.radius10),
        ),
      ),
    ),
  ),
);
