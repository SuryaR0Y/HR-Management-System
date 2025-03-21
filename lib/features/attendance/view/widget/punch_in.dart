import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_label.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class PunchIn extends StatefulWidget {
  const PunchIn({super.key});

  @override
  State<PunchIn> createState() => _PunchInState();
}

class _PunchInState extends State<PunchIn> {
  final _dateEditingController = TextEditingController();
  final _timeEditingController = TextEditingController();
  final _commentsEditingController = TextEditingController();
  final FocusNode _commentsFocusNode = FocusNode(); 

  @override
  void initState() {
    _dateEditingController.text = Helper.todayDate;
    _timeEditingController.text = Helper.currentTime;
    _commentsEditingController.text = 'Key: 30';
    super.initState();
  }

  @override
  void dispose() {
    _dateEditingController.dispose();
    _timeEditingController.dispose();
    _commentsEditingController.dispose();
   _commentsFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingMedium),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(AppConstants.spacingMedium),
          CustomTextField(
            textEditingController: _dateEditingController,
            label: StringConstants.date,
            
            isRequired: true,
            isEnabled: false,
            //fillColor: context.colorScheme.secondary,
          ),
          const Gap(AppConstants.spacingMedium),
          CustomTextField(
            textEditingController: _timeEditingController,
            label: StringConstants.time,
            //fillColor: context.colorScheme.secondary,
            isRequired: true,
            isEnabled: false,
          ),
          const Gap(AppConstants.spacingMedium),
          CustomTextField(
            textEditingController: _commentsEditingController,
            label: StringConstants.comments,
            maxLines: 5,
            
          ),
          const Gap(AppConstants.spacingMedium),
          CustomButton(
            width: double.infinity,
            radius: AppConstants.radiusSmall,
            title: StringConstants.submit,
            color: context.colorScheme.secondary,
          
            onPressed: () {}, 
          )
        ],
      ),
    );
  }
}
