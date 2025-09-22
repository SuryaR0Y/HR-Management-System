import 'package:flutter/widgets.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomLabel extends StatelessWidget {
  const CustomLabel({super.key, required this.label, this.isRequired = false});
  final String label;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: " $label",
        style: context.textTheme.bodySmall?.copyWith(color: ColorPalette.label, fontWeight: FontWeight.bold),
        children: isRequired
            ? [
                TextSpan(
                  text: " *",
                  style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.primary),
                )
              ]
            : [],
      ),
    );
  }
}
