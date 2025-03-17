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
      color: context.colorScheme.primaryContainer,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icons, size: AppConstants.iconSizeSmall),
          const Gap(5),
          Text(title, style: context.textTheme.bodySmall!.copyWith(color: context.colorScheme.secondary)),
        ],
      ),
    );
  }
}
