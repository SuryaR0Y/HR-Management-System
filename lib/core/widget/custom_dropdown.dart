import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/extensions.dart';

class CustomDropdown extends StatelessWidget {
  const CustomDropdown({super.key, required this.list, required this.onChange});

  final List<String> list;
  final void Function(String? value) onChange;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      child: DropdownMenu(
          initialSelection: list.first,
          onSelected: onChange,
          textStyle: context.textTheme.bodyLarge,
          inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: context.colorScheme.surfaceDim))),
          dropdownMenuEntries: list.map<DropdownMenuEntry<String>>((String value) {
            return DropdownMenuEntry<String>(value: value, label: value.toString());
          }).toList()),
    );
  }
}
