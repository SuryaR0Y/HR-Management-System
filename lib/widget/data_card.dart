import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

import 'custom_badges.dart';

class DataCard extends StatelessWidget {
  const DataCard({
    super.key,
    required this.cardTitle,
    required this.description,
    required this.statusBadge,
    this.color,
    this.statusBadgeColor,
    this.action,
  });

  final String cardTitle;
  final String description;
  final String statusBadge;
  final Color? color;
  final Color? statusBadgeColor;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radius10),
            color: color ?? context.colorScheme.primaryContainer),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomBadges(
                  title: statusBadge,
                  borderRadius: 5,
                  backGroundColor:
                      statusBadgeColor ?? context.colorScheme.secondary,
                ),
                action ?? Container()
              ],
            ),
            const Gap(10),
            Text(
              cardTitle,
              style: context.textTheme.labelMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colorScheme.secondary),
            ),
            const Gap(2),
            Text(
              description,
              maxLines: 2,
              style: context.textTheme.labelSmall!.copyWith(
                  overflow: TextOverflow.ellipsis,
                  color: context.colorScheme.secondary),
            ),
            const Gap(10),
          ],
        ));
  }
}
