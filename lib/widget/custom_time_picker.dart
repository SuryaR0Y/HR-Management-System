import 'package:flutter/material.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({
    super.key,
    required this.textEditingController,
    required this.label,
  });
  final TextEditingController textEditingController;
  final String label;

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  Future<void> _selectTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    // Ensure the widget is still mounted before using the context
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
        fillColor: Colors.transparent,
        isEnabled: false,
      ),
    );
  }
}
