import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorPalette.white,
    appBarTheme: _appBar,
    inputDecorationTheme: _inputDecorationTheme,
    tabBarTheme: const TabBarThemeData(
      labelColor: ColorPalette.onSurface,
      unselectedLabelColor: ColorPalette.onSurface,
      indicatorColor: ColorPalette.primary,
      labelPadding: EdgeInsets.zero,
      dividerColor: Colors.transparent,
    ),
    elevatedButtonTheme: _elevatedButtonThemeData,
    colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: ColorPalette.primary,
        onPrimary: ColorPalette.onSurface,
        secondary: ColorPalette.secondary,
        onSecondary: ColorPalette.white,
        error: ColorPalette.error,
        onError: ColorPalette.white,
        surface: ColorPalette.surface,
        onSurface: ColorPalette.onSurface,
        primaryFixed: ColorPalette.primaryFixed,
        primaryFixedDim: ColorPalette.primary.withValues(alpha: .70)),
    fontFamily: GoogleFonts.poppins().fontFamily,
    textTheme: GoogleFonts.poppinsTextTheme(),
  );
}

InputBorder _border = InputBorder.none;

AppBarTheme _appBar =
    const AppBarTheme(scrolledUnderElevation: 0.0, backgroundColor: ColorPalette.primary, iconTheme: IconThemeData(color: ColorPalette.surface));

InputDecorationTheme _inputDecorationTheme = InputDecorationTheme(
  floatingLabelBehavior: FloatingLabelBehavior.never,
  border: _border,
  errorBorder: _border,
  disabledBorder: _border,
  enabledBorder: _border,
  contentPadding: const EdgeInsets.all(AppConstants.spacing15),
);

ElevatedButtonThemeData _elevatedButtonThemeData = const ElevatedButtonThemeData(
  style: ButtonStyle(
    backgroundColor: WidgetStatePropertyAll(ColorPalette.primary),
    foregroundColor: WidgetStatePropertyAll(ColorPalette.white),
    elevation: WidgetStatePropertyAll(0),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(AppConstants.radius8),
        ),
      ),
    ),
  ),
);
