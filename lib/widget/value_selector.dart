import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class ValueSelector extends StatefulWidget {
  final Function(String) onChanged;

  final String firstValue;
  final String secondValue;
  final String initialValue;
  const ValueSelector({super.key, required this.onChanged, required this.firstValue, required this.secondValue, required this.initialValue});

  @override
  State<ValueSelector> createState() => _ValueSelectorState();
}

class _ValueSelectorState extends State<ValueSelector> {
  String selected = "";

  @override
  void initState() {
    super.initState();
    selected = widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant ValueSelector oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if initialValue changed after rebuild
    if (oldWidget.initialValue != widget.initialValue) {
      setState(() {
        selected = widget.initialValue;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(color: ColorPalette.border, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [_optionTile(widget.firstValue), _optionTile(widget.secondValue)]),
    );
  }

  Expanded _optionTile(String selectedValue) {
    final bool isSelected = selected == selectedValue;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selected = selectedValue;
          });
          widget.onChanged(selectedValue);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(color: isSelected ? ColorPalette.white : ColorPalette.border, borderRadius: BorderRadius.circular(12)),
          child: Center(
            child: Text(
              selectedValue,
              style: TextStyle(
                color: isSelected ? Colors.blue : Colors.black87,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
