import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomDropdown extends StatelessWidget {
  const CustomDropdown({super.key, required this.list, required this.onChange});

  final List<String> list;
  final void Function(String? value) onChange;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
        initialSelection: list.first,
        onSelected: onChange,
        textStyle: context.textTheme.bodyMedium,
        menuHeight: context.height * .30,
        inputDecorationTheme: InputDecorationTheme(
            constraints: const BoxConstraints(maxHeight: 50),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                borderSide: BorderSide(color: context.colorScheme.primary),
                )
                ),
        dropdownMenuEntries:
            list.map<DropdownMenuEntry<String>>((String value) {
          return DropdownMenuEntry<String>(
              labelWidget: Text(value, style: context.textTheme.bodyMedium),
              value: value,
              label: value.toString());
        }).toList()
        );
  }
}
