import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DetailsColumn extends StatelessWidget {
  const DetailsColumn({super.key, required this.heading, required this.data});

  final String heading;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
          ),
          const Gap(AppConstants.spacing5),
          Text(data),
        ],
      ),
    );
  }
}
