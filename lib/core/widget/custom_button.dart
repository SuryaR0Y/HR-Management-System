import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key, required this.onPressed, required this.title, this.color});
  final void Function() onPressed;
  final String title;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(color),
              elevation: const WidgetStatePropertyAll(0),
              shape: const WidgetStatePropertyAll(
                  RoundedRectangleBorder(borderRadius: BorderRadius.zero))),
          child: Text(
            title,
            style: TextStyle(
                color: context.colorScheme.surfaceContainerLowest,
                fontSize: 12),
          )),
    );
  }
}
