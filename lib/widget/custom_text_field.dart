import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';

import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final bool isRequired;
  final bool isEnabled;
  final TextEditingController textEditingController;
  final int maxLines;
  final Color? fillColor;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  const CustomTextField(
      {super.key,
      required this.label,
      this.isRequired = false,
      this.isEnabled = true,
      required this.textEditingController,
      this.maxLines = 1,
      this.fillColor,
      this.obscureText = false,
      this.suffixIcon,
      this.validator});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: widget.label, isRequired: widget.isRequired),
        const Gap(AppConstants.spacing5),
        Container(
          decoration: BoxDecoration(
            color: context.colorScheme.onPrimary,
            borderRadius: BorderRadius.circular(AppConstants.radius10),
            boxShadow: [
              BoxShadow(
                color:
                    context.colorScheme.primary.withAlpha(AppConstants.alpha40),
                spreadRadius: AppConstants.spread3,
                blurRadius: AppConstants.blur3,
                offset: const Offset(0, AppConstants.offset3),
              ),
            ],
          ),
          child: TextFormField(
            maxLines: widget.maxLines,
            controller: widget.textEditingController,
            obscureText: widget.obscureText,
            style: context.textTheme.bodySmall,
            cursorColor: context.colorScheme.secondary,
            validator: widget.validator,
            decoration: const InputDecoration().copyWith(
              enabled: widget.isEnabled,
              filled: !widget.isEnabled,
            ),
          ),
        ),
      ],
    );
  }
}
