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
      required this.updatedOn,
      required this.updatedBy,
      required this.departments});

  final String cardTitle;
  final String description;
  final String statusBadge;
  final String updatedOn;
  final String updatedBy;
  final String departments;

  Widget _buildSubInfo(String heading, String desc, BuildContext ctx) {
    final TextStyle textStyle =
        ctx.textTheme.bodySmall!.copyWith(color: ctx.colorScheme.outline);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(heading, style: textStyle),
        Text(desc, style: textStyle),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              color: context.colorScheme.secondaryContainer),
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
              _buildSubInfo('Updated On', '19/11/2016', context),
              _buildSubInfo("Updated By", "Anand Kumar Singh", context),
              _buildSubInfo("Departments", "All Departments", context),
            ],
          )),
    );
  }
}
