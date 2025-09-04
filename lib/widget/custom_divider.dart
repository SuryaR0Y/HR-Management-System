import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key, this.thickness = 0.5, this.dividerColor = ColorPalette.label});

  final double thickness;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thickness,
      color: dividerColor,
    );
  }
}
