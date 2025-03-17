import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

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
      height: 45,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(
              backgroundColor:
                  WidgetStatePropertyAll(color ?? context.colorScheme.secondary),
              elevation: const WidgetStatePropertyAll(0),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.all(Radius.circular(radius ?? 0))))),
          child: Text(
            title,
            style: context.textTheme.bodyMedium!
                .copyWith(color: context.colorScheme.surfaceContainerLowest),
          )),
    );
  }
}
