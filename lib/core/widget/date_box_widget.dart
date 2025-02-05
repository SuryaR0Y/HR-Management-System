import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class DateBoxWidget extends StatelessWidget {
  const DateBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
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
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.surfaceContainerLowest,
              )),
          Text(
            '25',
            style: context.textTheme.bodyLarge!.copyWith(
                fontSize: 18,
                color: context.colorScheme.surfaceContainerLowest,
                fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
