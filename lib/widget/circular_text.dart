import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CircularText extends StatelessWidget {
  const CircularText({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final double avatarWidth = screenWidth * 0.10;
    final double avatarHeight = avatarWidth;

    return Container(
      width: avatarWidth,
      height: avatarHeight,
      decoration: BoxDecoration(
        color: context.colorScheme.primaryFixed,
        borderRadius: BorderRadius.circular(AppConstants.radius8),
      ),
      child: Center(
          child: Text(
        text,
        style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold, color: context.colorScheme.onPrimary),
      )),
    );
  }
}
