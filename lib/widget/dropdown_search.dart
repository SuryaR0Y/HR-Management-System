import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class DropdownSearch extends StatelessWidget {
  const DropdownSearch({
    super.key,
    required this.dropDownList,
    required this.label,
    this.isRequired = false,
    this.onChanged,
    this.formKey,
    this.validation,
  });
  final List<DropDownValueModel> dropDownList;
  final String label;
  final bool isRequired;
  final ValueChanged<DropDownValueModel>? onChanged;
  final Key? formKey;
  final String? Function(String?)? validation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: label, isRequired: isRequired),
        const Gap(AppConstants.spacing5),
        Form(
          key: formKey,
          child: DropDownTextField(
            onChanged: (value) {
              if (value != null && onChanged != null) {
                onChanged!(value);
              }
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
            textFieldDecoration: InputDecoration(
              border: const OutlineInputBorder(),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.secondary, width: 0.5)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              errorBorder:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.error, width: 0.5)),
            ),
            enableSearch: false,
            clearOption: false,
            dropDownIconProperty: IconProperty(
              icon: Icons.keyboard_arrow_down_outlined,
              color: context.colorScheme.primaryFixed,
            ),
            textStyle: context.textTheme.bodySmall!.copyWith(
              color: context.colorScheme.primary,
            ),
            listTextStyle: context.textTheme.labelSmall!.copyWith(color: context.colorScheme.primary),
            searchDecoration: InputDecoration(
              border: const OutlineInputBorder(),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.secondary, width: 0.5)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.onSurface, width: 0.5)),
              errorBorder:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: ColorPalette.error, width: 0.5)),
            ),
            dropDownList: dropDownList,
            validator: validation,
          ),
        ),
      ],
    );
  }
}
