import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker({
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
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2010),
      lastDate: DateTime(2100),
      builder: (BuildContext context, Widget? child) {
        final colorScheme = Theme.of(context).colorScheme;

        return Theme(
          data: ThemeData(
              colorScheme: ColorScheme.light(
                  primary: colorScheme.primary,
                  onPrimary: context.colorScheme.onSecondary,
                  onSurface: context.colorScheme.onPrimary,
                  secondary: colorScheme.primary,
                  onSecondary: context.colorScheme.onPrimary),
              primaryColor: context.colorScheme.surface,
              buttonTheme: const ButtonThemeData(
                textTheme: ButtonTextTheme.accent,
              ),
              textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: context.colorScheme.onPrimary))),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (pickedDate != null) {
      widget.textEditingController.text = Helper.getFormattedDate(pickedDate.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _selectDate,
      child: CustomTextField(
        textEditingController: widget.textEditingController,
        label: widget.label,
        suffixIcon: const Icon(
          Icons.calendar_today_outlined,
          size: 20,
        ),
        isRequired: widget.isRequired,
        enabled: false,
        formKey: widget.formKey,
        validation: widget.validation,
      ),
    );
  }
}
