import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.title, required this.icons});
  final String title;
  final Widget icons;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorPalette.iconContainer,
      child: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            icons,
            const Gap(5),
            Text(title, style: context.textTheme.labelSmall!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
