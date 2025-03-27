import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomBadges extends StatelessWidget {
  const CustomBadges({
    super.key,
    required this.title,
    this.borderRadius = 20,
    this.titleSize,
    this.isItalic = false,
    this.isBold = false,
    this.textColor,
    this.backGroundColor = ColorPalette.appBlack,
  });
  final String title;
  final double? titleSize;
  final double borderRadius;
  final bool isItalic;
  final bool isBold;
  final Color? textColor;
  final Color backGroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        decoration: BoxDecoration(
            color: backGroundColor,
            borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(title,
            style: context.textTheme.labelSmall!.copyWith(
              fontSize: titleSize,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
              color: textColor ?? context.colorScheme.surfaceContainerLowest,
            )),
      ),
    );
  }
}
