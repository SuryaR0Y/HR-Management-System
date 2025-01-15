import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class DateBoxWidget extends StatelessWidget {
  const DateBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: context.colorScheme.tertiary,
        borderRadius: const BorderRadius.all(
          Radius.circular(8),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('JAN',
              style:
                  TextStyle(color: context.colorScheme.surfaceContainerLowest)),
          Text('25',
              style: TextStyle(
                  fontSize: 18,
                  color: context.colorScheme.surfaceContainerLowest,
                  fontWeight: FontWeight.bold))
        ],
      ),
    );
  }
}
