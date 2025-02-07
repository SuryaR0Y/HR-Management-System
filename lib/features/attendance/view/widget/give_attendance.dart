import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/widget/container_title.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class GiveAttendance extends StatefulWidget {
  const GiveAttendance({super.key});

  @override
  State<GiveAttendance> createState() => _GiveAttendanceState();
}

class _GiveAttendanceState extends State<GiveAttendance> {
  final _dateEditingController = TextEditingController();
  final _timeEditingController = TextEditingController();
  final _commentsEditingController = TextEditingController();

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Gap(AppConstants.spacingLarge),
          ContainerTitle(
            showIcon: false,
            title: "Punch In",
            actionWidget: Icon(Icons.shuffle),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingMedium),
              child: Column(
                children: [
                  const Gap(AppConstants.spacingLarge),
                  CustomTextField(
                    textEditingController: _dateEditingController,
                    label: 'Date',
                    isRequired: true,
                    isEnabled: false,
                  ),
                  const Gap(AppConstants.spacingLarge),
                  CustomTextField(
                    textEditingController: _timeEditingController,
                    label: 'Time',
                    isRequired: true,
                    isEnabled: false,
                  ),
                  const Gap(AppConstants.spacingLarge),
                  CustomTextField(
                    textEditingController: _commentsEditingController,
                    label: 'Comments',
                    maxLines: 5,
                  ),
                  const Gap(AppConstants.spacingMedium),
                  CustomButton(
                    radius: AppConstants.radiusSmall,
                    title: 'Submit',
                    onPressed: () {},
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
