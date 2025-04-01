import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';

import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({super.key, required this.isRemember});
  final bool isRemember;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 20,
          width: 20,
          child: Checkbox(
            value: isRemember,
            onChanged: (value) {},
            checkColor: context.colorScheme.onPrimary,
            side: BorderSide(color: context.colorScheme.primary, width: 1),
            activeColor: context.colorScheme.primary,
          ),
        ),
        const Gap(AppConstants.spacing5),
        Text(StringConstants.rememberMe, style: context.textTheme.labelMedium),
      ],
    );
  }
}
