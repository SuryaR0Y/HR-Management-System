import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.title,
    this.color,
    this.width = double.infinity,
    this.isLoading = false,
    this.isDisabled = false,
    this.titleSize,
  });
  final void Function() onPressed;
  final String title;
  final Color? color;
  final double width;
  final bool isLoading;
  final bool isDisabled;
  final double? titleSize;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: AppConstants.buttonHeight,
      child: ElevatedButton(
          onPressed: (isLoading || isDisabled) ? null : onPressed,
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll((isLoading || isDisabled)
                ? context.colorScheme.secondary
                : color),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isLoading
                  ? LoadingAnimationWidget.inkDrop(
                      color: context.colorScheme.onPrimary,
                      size: AppConstants.size24)
                  : Flexible(
                      child: Text(title,
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: context.colorScheme.onPrimary,
                            fontSize: titleSize,
                          )),
                    ),
            ],
          )),
    );
  }
}
