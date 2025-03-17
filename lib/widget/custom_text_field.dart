import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/custom_label.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    this.isRequired = false,
    this.isEnabled = true,
    required this.textEditingController,
    this.maxLines = 1,
    this.fillColor,
  });

  final String label;
  final bool isRequired;
  final bool isEnabled;
  final TextEditingController textEditingController;
  final int maxLines;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: label, isRequired: isRequired,),
        const Gap(AppConstants.spacingVerySmall),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
              color: context.colorScheme.secondary.withAlpha(25), 
              spreadRadius: 3,
              blurRadius: 5,   
              offset: Offset(0, 3), 
            ),
            ]
          ),
          child: TextFormField(
              maxLines: maxLines,
              controller: textEditingController,
              
              style: context.textTheme.bodyMedium!.copyWith(color: context.colorScheme.secondary),
              cursorColor: context.colorScheme.secondary,
              decoration: const InputDecoration().copyWith(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: const EdgeInsets.all(AppConstants.spacingMedium),
               // focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                enabled: isEnabled,
                filled: !isEnabled,
                //fillColor: fillColor ?? context.colorScheme.primary,
                // focusedBorder: OutlineInputBorder(
                //   borderSide:BorderSide(color: context.colorScheme.secondary)
                // )
                
              ),
               
              ),
        ),
      ],
    );
  }
}
