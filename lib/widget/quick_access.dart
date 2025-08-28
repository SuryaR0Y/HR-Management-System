import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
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
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                actionIcon,
                const Gap(AppConstants.spacing30),
                Text(
                  title,
                  style: TextStyle(color: context.colorScheme.primary),
                ),
                const Spacer(),
                Image.asset(
                  'assets/images/right-arrow.png',
                  height: 20,
                ),
              ],
            ),
          ),
        ),
        const Divider(),
      ],
    );
  }
}
