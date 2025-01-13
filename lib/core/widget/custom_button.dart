import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onPressed,
      required this.title,
      this.color = AppColors.activeColor});
  final void Function() onPressed;
  final String title;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(color)),
          child: Text(
            title,
            style:
                const TextStyle(color: AppColors.backgroundColor, fontSize: 12),
          )),
    );
  }
}
