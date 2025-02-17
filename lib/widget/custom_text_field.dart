import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    this.isRequired = false,
    this.isEnabled = true,
    required this.textEditingController,
    this.maxLines = 1,
    this.fillColor,
  });

  final String label;
  final bool isRequired;
  final bool isEnabled;
  final TextEditingController textEditingController;
  final int maxLines;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: label, isRequired: isRequired),
        const Gap(AppConstants.spacingVerySmall),
        TextFormField(
            maxLines: maxLines,
            controller: textEditingController,
            style: context.textTheme.bodyMedium,
            decoration: const InputDecoration().copyWith(
              enabled: isEnabled,
              filled: !isEnabled,
              fillColor: fillColor ?? context.colorScheme.surfaceContainerHigh,
            )),
      ],
    );
  }
}
