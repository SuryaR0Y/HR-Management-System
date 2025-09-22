import 'package:flutter/material.dart';

class CustomRadioButtons extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String initialValue;

  const CustomRadioButtons({
    super.key,
    required this.onChanged,
    required this.initialValue,
  });

  @override
  State<CustomRadioButtons> createState() => _CustomRadioButtonsState();
}

class _CustomRadioButtonsState extends State<CustomRadioButtons> {
  int selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialValue == "Yes" ? 0 : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Half-day?",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        ToggleButtons(
          isSelected: [selectedIndex == 0, selectedIndex == 1],
          onPressed: (index) {
            setState(() {
              selectedIndex = index;
            });
            widget.onChanged(index == 0 ? "Yes" : "No");
          },
          borderRadius: BorderRadius.circular(8),
          borderColor: Colors.grey.shade400,
          selectedBorderColor: Colors.blue,
          fillColor: Colors.blue.shade50,
          selectedColor: Colors.blue,
          color: Colors.black87,
          constraints: const BoxConstraints(
            minHeight: 40,
            minWidth: 80,
          ),
          children: const [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.radio_button_unchecked, size: 18),
                SizedBox(width: 6),
                Text("Yes"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.radio_button_unchecked, size: 18),
                SizedBox(width: 6),
                Text("No"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
