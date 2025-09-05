import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class SectionContainer extends StatelessWidget {
  const SectionContainer({super.key, required this.containerWidget});

  final Widget containerWidget;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
          color: context.colorScheme.onPrimary,
          border: Border.all(color: context.colorScheme.primary, width: 0.5),
          borderRadius: const BorderRadius.all(Radius.circular(12))),
      child: containerWidget,
    );
  }
}
