import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DateBoxWidget extends StatelessWidget {
  const DateBoxWidget(
      {super.key, required this.month, required this.date, this.color});

  final String month;
  final String date;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing10),
      decoration: BoxDecoration(
        color: color ?? context.colorScheme.primaryFixedDim,
        borderRadius: const BorderRadius.all(
          Radius.circular(AppConstants.spacing10),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(month,
              style: context.textTheme.bodySmall!.copyWith(
                color: context.colorScheme.surfaceContainerLowest,
              )),
          Text(date,
              style: context.textTheme.bodyMedium!.copyWith(
                  color: context.colorScheme.surfaceContainerLowest,
                  fontWeight: FontWeight.bold))
        ],
      ),
    );
  }
}
