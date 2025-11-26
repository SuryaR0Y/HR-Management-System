import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    required this.onPressed,
    required this.title,
    this.color,
    this.width = double.infinity,
    this.titleSize,
    this.icon = const SizedBox(),
  });
  final void Function() onPressed;
  final String title;
  final Color? color;
  final double width;
  final double? titleSize;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: AppConstants.buttonHeight,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(backgroundColor: ColorPalette.surface, side: BorderSide(width: 1, color: ColorPalette.primary)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const Gap(AppConstants.spacing5),
              Flexible(
                child: Text(title,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.primary,
                      fontSize: titleSize,
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ],
          )),
    );
  }
}
