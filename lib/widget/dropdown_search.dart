import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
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
        const Gap(AppConstants.spacing5),
        Container(
          decoration: BoxDecoration(
              color: ColorPalette.appWhite,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: ColorPalette.appBlack.withAlpha(25),
                  spreadRadius: 3,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ]),
          child: DropDownTextField(
            textFieldDecoration:
                const InputDecoration(border: InputBorder.none),
            enableSearch: true,
            searchTextStyle: context.textTheme.labelSmall!
                .copyWith(color: context.colorScheme.secondary),
            clearOption: false,
            dropDownIconProperty: IconProperty(
              icon: Icons.keyboard_arrow_down_outlined,
              color: context.colorScheme.secondary,
            ),
            textStyle: context.textTheme.bodyMedium!.copyWith(
              color: context.colorScheme.secondary,
            ),
            listTextStyle: context.textTheme.labelSmall!
                .copyWith(color: context.colorScheme.secondary),
            searchDecoration: const InputDecoration().copyWith(
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: context.colorScheme.surface)),
                contentPadding: const EdgeInsets.all(AppConstants.spacing5)),
            dropDownList: dropDownList,
          ),
        ),
      ],
    );
  }
}
