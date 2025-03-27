import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_text_style.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({super.key, required this.isRemember});
  final bool isRemember;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: isRemember,
          onChanged: (value) {},
          checkColor: ColorPalette.appWhite,
          side: const BorderSide(color: ColorPalette.appBlack, width: 1),
          activeColor: ColorPalette.appBlack,
        ),
        Text(StringConstants.rememberMe, style: AppTextStyle.font13),
      ],
    );
  }
}
