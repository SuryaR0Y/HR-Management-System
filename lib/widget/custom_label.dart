import 'package:flutter/widgets.dart';
import 'package:hrmware/core/constants/app_text_style.dart';

class CustomLabel extends StatelessWidget {
  const CustomLabel({super.key, required this.label, this.isRequired = false});
  final String label;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: " $label",
        style: AppTextStyle.font13,
        children: isRequired
            ? [
                TextSpan(
                  text: " *",
                  style: AppTextStyle.font13,
                )
              ]
            : [],
      ),
    );
  }
}
