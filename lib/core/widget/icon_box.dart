import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class IconBox extends StatelessWidget {
  const IconBox({super.key, required this.icon, this.onTap});

  final Widget icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration:
            BoxDecoration(border: Border.all(color: context.colorScheme.surfaceDim), borderRadius: const BorderRadius.all(Radius.circular(10))),
        child: icon,
      ),
    );
  }
}
