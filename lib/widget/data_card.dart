import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DataCard extends StatelessWidget {
  const DataCard(
      {super.key,
      required this.cardTitle,
      required this.description,
      required this.bottomWidget,
      this.color,
      this.statusBadgeColor,
      this.action,
      this.extra = '',
      this.radius = AppConstants.radius8,
      this.titleColor,
      this.descColor,
      this.extraTextColor,
      this.borderWidth,
      this.borderColor});

  final String cardTitle;
  final Widget description;
  final Widget bottomWidget;
  final Color? color;
  final Color? statusBadgeColor;
  final Widget? action;
  final String extra;
  final double radius;
  final Color? titleColor;
  final Color? descColor;
  final Color? extraTextColor;
  final double? borderWidth;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(width: borderWidth ?? 0, color: borderColor ?? context.colorScheme.surface),
            color: color ?? context.colorScheme.primaryContainer),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppConstants.spacing10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelMedium!.copyWith(fontWeight: FontWeight.bold, color: titleColor ?? context.colorScheme.onPrimary),
                  ),
                  action ?? Container()
                ],
              ),
            ),
            description,
            Padding(
              padding: const EdgeInsets.all(AppConstants.spacing10),
              child: bottomWidget,
            ),
          ],
        ));
  }
}
