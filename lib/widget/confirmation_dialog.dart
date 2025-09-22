import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';

class ConfirmationDialog extends StatelessWidget {
  const ConfirmationDialog({
    super.key,
    required this.message,
    this.confirmButtonText = 'Confirm',
    this.cancelButtonText = 'Cancel',
    this.buttonWidth = 80,
    required this.onPressConfirmButton,
    required this.onPressCancelButton,
  });

  final double buttonWidth;
  final String cancelButtonText;
  final String confirmButtonText;
  final String message;
  final void Function() onPressCancelButton;
  final void Function() onPressConfirmButton;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorPalette.surface,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(38),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
            const Gap(40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: onPressConfirmButton,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(context.colorScheme.primary),
                    foregroundColor: WidgetStatePropertyAll(context.colorScheme.onSecondary),
                  ),
                  child: Text(confirmButtonText),
                ),
                ElevatedButton(
                  onPressed: onPressCancelButton,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(context.colorScheme.error),
                    foregroundColor: WidgetStatePropertyAll(context.colorScheme.onSecondary),
                  ),
                  child: Text(cancelButtonText),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
