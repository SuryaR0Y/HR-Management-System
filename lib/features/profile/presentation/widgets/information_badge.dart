import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class InformationBadge extends StatelessWidget {
  const InformationBadge({
    super.key,
    required this.title,
    this.borderRadius = 20,
    this.titleSize,
    this.isItalic = false,
    this.isBold = false,
    this.textColor,
    this.backGroundColor,
  });
  final String title;
  final double? titleSize;
  final double borderRadius;
  final bool isItalic;
  final bool isBold;
  final Color? textColor;
  final Color? backGroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        decoration: BoxDecoration(
            color: backGroundColor ?? context.colorScheme.surface,
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            border: Border.all(color: context.colorScheme.primary)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(title,
            style: context.textTheme.labelSmall!.copyWith(
              fontSize: titleSize,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
              color: textColor ?? context.colorScheme.primary,
            )),
      ),
    );
  }
}
