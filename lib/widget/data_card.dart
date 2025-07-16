import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

import 'custom_badges.dart';

class DataCard extends StatelessWidget {
  const DataCard(
      {super.key,
      required this.cardTitle,
      required this.description,
      required this.statusBadge,
      this.color,
      this.statusBadgeColor,
      this.action,
      this.extra = '',
      this.radius = AppConstants.radius8,
      this.titleColor,
      this.descColor,
      this.extraTextColor});

  final String cardTitle;
  final String description;
  final String statusBadge;
  final Color? color;
  final Color? statusBadgeColor;
  final Widget? action;
  final String extra;
  final double radius;
  final Color? titleColor;
  final Color? descColor;
  final Color? extraTextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(AppConstants.spacing10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius), color: color ?? context.colorScheme.primaryContainer),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
            Text(
              description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: descColor ?? context.colorScheme.onPrimary),
            ),
            const Gap(AppConstants.spacing10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomBadges(
                  title: statusBadge,
                  borderRadius: AppConstants.radius8,
                  backGroundColor: statusBadgeColor ?? context.colorScheme.primaryFixed,
                ),
                Text(extra, style: context.textTheme.labelSmall!.copyWith(color: extraTextColor ?? context.colorScheme.onPrimary))
              ],
            ),
          ],
        ));
  }
}
