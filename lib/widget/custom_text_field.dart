import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hrmware/core/constants/color_palette.dart';

import 'package:hrmware/core/utils/extensions.dart';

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
  final TextInputType inputType;
  final List<TextInputFormatter> inputFormatters;
  final void Function(String)? onChanged;

  const CustomTextField({
    super.key,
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
    this.formKey,
    this.inputType = TextInputType.text,
    this.inputFormatters = const [],
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: TextFormField(
        initialValue: widget.initialValue,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        maxLines: widget.maxLines,
        controller: widget.textEditingController,
        obscureText: widget.isObscureText,
        style: context.textTheme.bodySmall,
        cursorColor: context.colorScheme.primary,
        enabled: widget.enabled,
        enableInteractiveSelection: true,
        keyboardType: widget.inputType,
        inputFormatters: widget.inputFormatters,
        onChanged: widget.onChanged,
        decoration: const InputDecoration().copyWith(
          filled: widget.showDisableColor,
          suffixIcon: widget.suffixIcon,
          hintText: widget.label,
          hintStyle: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label),
          fillColor: widget.showDisableColor == true ? ColorPalette.label.withValues(alpha: 0.1) : context.colorScheme.onSecondary,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.all(16),
          errorMaxLines: 3,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: ColorPalette.label, width: 0.5),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: ColorPalette.label, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: ColorPalette.primary, width: 0.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: ColorPalette.error, width: 0.5),
          ),
        ),
        validator: widget.validation,
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
      ),
    );
  }
}
