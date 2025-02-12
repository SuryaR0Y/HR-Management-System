import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/model/key_value.dart';
import 'package:hrmware/core/utils/extensions.dart';

import 'custom_badges.dart';

class DataCard extends StatelessWidget {
  const DataCard({
    super.key,
    required this.cardTitle,
    required this.description,
    required this.statusBadge,
    required this.data,
    this.color,
  });

  final String cardTitle;
  final String description;
  final String statusBadge;
  final List<KeyValue> data;
  final Color? color;

  Widget _buildSubInfo(String? heading, String? desc, BuildContext ctx) {
    final TextStyle textStyle =
        ctx.textTheme.bodySmall!.copyWith(color: ctx.colorScheme.outline);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(heading ?? 'N/A', style: textStyle),
        Text(desc ?? 'N/A', style: textStyle),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            color: color ?? context.colorScheme.secondaryContainer),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomBadges(
                  title: statusBadge,
                  borderRadius: 5,
                  isItalic: true,
                  backGroundColor: context.colorScheme.primary,
                ),
                Icon(
                  Icons.download_for_offline_outlined,
                  color: context.colorScheme.secondary,
                )
              ],
            ),
            const Gap(10),
            Text(
              cardTitle,
              style: context.textTheme.labelMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colorScheme.onSurface),
            ),
            const Gap(2),
            Text(
              description,
              maxLines: 2,
              style: context.textTheme.labelSmall!.copyWith(
                  overflow: TextOverflow.ellipsis,
                  color: context.colorScheme.onSurfaceVariant),
            ),
            const Gap(10),
            ...data.map(
              (item) => _buildSubInfo(item.key, item.value, context),
            ),
          ],
        ));
  }
}
