import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DetailsRow extends StatelessWidget {
  const DetailsRow({super.key, required this.heading, required this.data, this.isMedicalCertificate = false});

  final String heading;
  final String data;
  final bool isMedicalCertificate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Text(
              heading,
              style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
            ),
          ),
          const Gap(AppConstants.spacing5),
          Flexible(
            child: Text(
              data,
              style: isMedicalCertificate
                  ? context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colorScheme.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: context.colorScheme.primary)
                  : context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
