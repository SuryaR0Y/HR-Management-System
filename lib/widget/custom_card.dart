import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.title, required this.icons});
  final String title;
  final IconData icons;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.colorScheme.primaryFixedDim,
      child: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icons,
              size: AppConstants.size24,
              color: context.colorScheme.onPrimary,
            ),
            const Gap(5),
            Text(title,
                style: context.textTheme.labelSmall!
                    .copyWith(color: context.colorScheme.onPrimary)),
          ],
        ),
      ),
    );
  }
}
