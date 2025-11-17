import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/icon_container.dart';

class QuickActionWidget extends StatelessWidget {
  const QuickActionWidget({super.key, required this.icon, required this.iconContainerColor, required this.actionTitle, this.action});

  final Widget icon;
  final String actionTitle;
  final Color iconContainerColor;
  final void Function()? action;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: action,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.45,
        decoration: BoxDecoration(
          color: context.colorScheme.onSecondary,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          boxShadow: [
            BoxShadow(
              color: ColorPalette.label.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          children: [
            IconContainer(
              icon: icon,
              containerColor: iconContainerColor,
              radius: 22,
            ),
            const Gap(AppConstants.spacing10),
            Text(
              actionTitle,
              style: context.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
