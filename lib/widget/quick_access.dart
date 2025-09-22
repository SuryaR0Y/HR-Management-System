import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class QuickAccess extends StatelessWidget {
  const QuickAccess({
    super.key,
    required this.title,
    this.onTap,
    this.actionIcon = const SizedBox(),
  });
  final String title;
  final void Function()? onTap;
  final Widget actionIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.onSecondary,
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          boxShadow: [
            BoxShadow(
              color: ColorPalette.label.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                actionIcon,
                const Gap(AppConstants.spacing30),
                Text(
                  title,
                  style: TextStyle(color: context.colorScheme.onPrimary),
                ),
                const Spacer(),
                Image.asset(
                  'assets/images/right-arrow.png',
                  height: 14,
                  color: ColorPalette.label,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
