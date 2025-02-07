import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onPressed,
      required this.title,
      this.color,
      this.radius});
  final void Function() onPressed;
  final String title;
  final Color? color;
  final double? radius;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(
              backgroundColor:
                  WidgetStatePropertyAll(color ?? context.colorScheme.primary),
              elevation: const WidgetStatePropertyAll(0),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.all(Radius.circular(radius ?? 0))))),
          child: Text(
            title,
            style: context.textTheme.bodySmall!
                .copyWith(color: context.colorScheme.surfaceContainerLowest),
          )),
    );
  }
}
