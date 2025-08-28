import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';

import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final bool isRequired;
  final bool showDisableColor;
  final TextEditingController textEditingController;
  final int maxLines;
  final Color? fillColor;
  final bool isObscureText;
  final Widget? suffixIcon;
  final String? initialValue;
  final bool enabled;
  final String? Function(String?)? validation;
  final Key? formKey;

  const CustomTextField(
      {super.key,
      required this.label,
      this.isRequired = false,
      this.showDisableColor = false,
      required this.textEditingController,
      this.maxLines = 1,
      this.fillColor,
      this.isObscureText = false,
      this.suffixIcon = const SizedBox(),
      this.initialValue,
      this.enabled = true,
      this.validation,
      this.formKey});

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
        // Container(
        //   decoration: BoxDecoration(
        //     color: context.colorScheme.onPrimary,
        //     borderRadius: BorderRadius.circular(AppConstants.radius8),
        //     boxShadow: [
        //       BoxShadow(
        //         color: context.colorScheme.primary.withAlpha(AppConstants.alpha40),
        //         spreadRadius: AppConstants.spread3,
        //         blurRadius: AppConstants.blur3,
        //         offset: const Offset(0, AppConstants.offset3),
        //       ),
        //     ],
        //   ),
        // child:
        Form(
          key: widget.formKey,
          child: TextFormField(
            initialValue: widget.initialValue,
            maxLines: widget.maxLines,
            controller: widget.textEditingController,
            obscureText: widget.isObscureText,
            style: context.textTheme.bodySmall,
            cursorColor: context.colorScheme.secondary,
            enabled: widget.enabled,
            decoration: const InputDecoration().copyWith(
              filled: widget.showDisableColor,
              suffixIcon: widget.suffixIcon,
              border: const OutlineInputBorder(),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.secondary, width: 0.5)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              errorBorder:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.error, width: 0.5)),
            ),
            validator: widget.validation,
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
          ),
        ),
        // ),
      ],
    );
  }
}
