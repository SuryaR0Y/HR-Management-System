import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class CustomBadges extends StatelessWidget {
  const CustomBadges({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: const BorderRadius.all(Radius.circular(20))),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 8,
            fontStyle: FontStyle.italic,
            color: context.colorScheme.surfaceContainerLowest),
      ),
    );
  }
}
