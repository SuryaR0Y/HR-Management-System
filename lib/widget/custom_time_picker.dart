import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({
    super.key,
    required this.textEditingController,
    required this.label,
    this.isRequired = false,
    this.formKey,
    this.validation,
  });
  final TextEditingController textEditingController;
  final String label;
  final bool isRequired;
  final Key? formKey;
  final String? Function(String?)? validation;

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  Future<void> _selectTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        final colorScheme = Theme.of(context).colorScheme;

        return Theme(
          data: ThemeData(
              colorScheme: ColorScheme.light(
                  primary: colorScheme.primary,
                  onPrimary: context.colorScheme.onSecondary,
                  surface: context.colorScheme.surface,
                  secondary: colorScheme.primary,
                  onSecondary: context.colorScheme.onPrimary),
              primaryColor: context.colorScheme.primary,
              buttonTheme: const ButtonThemeData(
                textTheme: ButtonTextTheme.accent,
              ),
              textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: context.colorScheme.onPrimary))),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (pickedTime != null) {
      widget.textEditingController.text = pickedTime.format(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _selectTime,
      child: CustomTextField(
        textEditingController: widget.textEditingController,
        label: widget.label,
        isRequired: widget.isRequired,
        enabled: false,
        formKey: widget.formKey,
        validation: widget.validation,
      ),
    );
  }
}
