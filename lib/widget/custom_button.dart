import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/app_text_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onPressed,
      required this.title,
      this.color,
      this.radius,
      this.width});
  final void Function() onPressed;
  final String title;
  final Color? color;
  final double? radius;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: AppConstants.buttonHeight,
      child: ElevatedButton(
          onPressed: onPressed,
          child: Text(title, style: AppTextStyle.buttonText)),
    );
  }
}
