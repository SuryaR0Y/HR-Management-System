import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class DropdownSearch extends StatelessWidget {
  const DropdownSearch({super.key, required this.dropDownList});
  final List<DropDownValueModel> dropDownList;

  @override
  Widget build(BuildContext context) {
    return DropDownTextField(
      enableSearch: true,
      searchTextStyle: context.textTheme.labelSmall,
      clearOption: true,
      textStyle: context.textTheme.bodyMedium,
      listTextStyle: context.textTheme.labelSmall,
      searchDecoration: const InputDecoration().copyWith(
          contentPadding: const EdgeInsets.all(AppConstants.spacingVerySmall)),
      dropDownList: dropDownList,
    );
  }
}
