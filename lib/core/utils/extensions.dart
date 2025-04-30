import 'package:flutter/material.dart';

extension BuildExtensions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  double get height => MediaQuery.sizeOf(this).height;
  double get width => MediaQuery.sizeOf(this).width;
  bool get isKeyboardOpened => MediaQuery.of(this).viewInsets.bottom != 0.0;
  double get keyboardHeight => MediaQuery.of(this).viewInsets.bottom;

  //SnackBar Extension
  void showSnackBar(String text) =>
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
      ));
}
