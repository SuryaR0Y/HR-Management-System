import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

extension BuildExtensions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  double get height => MediaQuery.sizeOf(this).height;
  double get width => MediaQuery.sizeOf(this).width;
  bool get isKeyboardOpened => MediaQuery.of(this).viewInsets.bottom != 0.0;
  double get keyboardHeight => MediaQuery.of(this).viewInsets.bottom;

  //SnackBar Extension
  void showSnackBar(String text) => showTopSnackBar(
        Overlay.of(this),
        CustomSnackBar.info(
            icon: Container(),
            backgroundColor: colorScheme.primaryFixed,
            message: text),
      );
}
