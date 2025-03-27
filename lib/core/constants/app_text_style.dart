import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class AppTextStyle {
  static const _baseStyle =
      TextStyle(fontFamily: 'Poppins', color: ColorPalette.appBlack);

  static final font13 = _baseStyle.copyWith(fontSize: 13);
  static final font16 = _baseStyle.copyWith(fontSize: 16);
  static final font28 = _baseStyle.copyWith(fontSize: 28);

  static final textFieldLabel = font13.copyWith(
    fontSize: 13,
    color: ColorPalette.appBlack70,
  );

  static final logoText = font28.copyWith(
      color: ColorPalette.appWhite, fontWeight: FontWeight.w600);

  static final blueText = font13.copyWith(
    color: ColorPalette.appBlue,
  );

  static final buttonText = font16.copyWith(
    color: ColorPalette.appWhite,
  );
}
