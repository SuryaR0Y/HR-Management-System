import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class DropdownSearch extends StatelessWidget {
  const DropdownSearch(
      {super.key,
      required this.dropDownList,
      required this.label,
      this.isRequired = false});
  final List<DropDownValueModel> dropDownList;
  final String label;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: label, isRequired: isRequired),
        const Gap(AppConstants.spacingVerySmall),
        DropDownTextField(
          enableSearch: true,
          searchTextStyle: context.textTheme.labelSmall,
          clearOption: false,
          dropDownIconProperty:
              IconProperty(icon: Icons.keyboard_arrow_down_outlined),
          textStyle: context.textTheme.bodyMedium,
          listTextStyle: context.textTheme.labelSmall,
          searchDecoration: const InputDecoration().copyWith(
              contentPadding:
                  const EdgeInsets.all(AppConstants.spacingVerySmall)),
          dropDownList: dropDownList,
        ),
      ],
    );
  }
}
