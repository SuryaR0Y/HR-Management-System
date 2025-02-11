import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    this.isRequired = false,
    this.isEnabled = true,
    required this.textEditingController,
    this.maxLines = 1,
  });

  final String label;
  final bool isRequired;
  final bool isEnabled;
  final TextEditingController textEditingController;
  final int maxLines;

  Widget _labelBuilder(String label) => Builder(builder: (context) {
        return RichText(
          text: TextSpan(
            text: label,
            style: context.textTheme.titleMedium,
            children: isRequired
                ? [
                    TextSpan(
                      text: "  *",
                      style: context.textTheme.titleMedium!
                          .copyWith(color: context.colorScheme.error),
                    )
                  ]
                : [],
          ),
        );
      });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        maxLines: maxLines,
        controller: textEditingController,
        style: context.textTheme.bodyMedium,
        decoration: const InputDecoration().copyWith(
            label: _labelBuilder(label),
            enabled: isEnabled,
            filled: !isEnabled,
            fillColor: context.colorScheme.surfaceContainerHigh));
  }
}
