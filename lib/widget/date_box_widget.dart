import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DateBoxWidget extends StatelessWidget {
  const DateBoxWidget({super.key, required this.month, required this.date, this.color, this.textColor = ColorPalette.white});

  final String month;
  final String date;
  final Color? color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing10),
      decoration: BoxDecoration(
        color: color ?? context.colorScheme.primaryFixedDim,
        borderRadius: const BorderRadius.all(
          Radius.circular(AppConstants.spacing10),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(month, style: context.textTheme.bodySmall!.copyWith(color: textColor, fontWeight: FontWeight.bold)),
          Text(date, style: context.textTheme.bodyMedium!.copyWith(color: textColor, fontWeight: FontWeight.bold))
        ],
      ),
    );
  }
}
