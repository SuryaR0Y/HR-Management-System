import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/widget/animated_tab_bar.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class PunchOut extends StatefulWidget {
  const PunchOut({super.key});

  @override
  State<PunchOut> createState() => _PunchOutState();
}

class _PunchOutState extends State<PunchOut> {
  final _dateEditingController = TextEditingController();
  final _timeEditingController = TextEditingController();
  final _commentsEditingController = TextEditingController();

  @override
  void initState() {
    _dateEditingController.text = Helper.todayDate;
    _timeEditingController.text = Helper.currentTime;
    _commentsEditingController.text = '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: AppConstants.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(AppConstants.spacingMedium),
            CustomTextField(
              textEditingController: _dateEditingController,
              label: StringConstants.date,
              isRequired: true,
              isEnabled: false,
            ),
            const Gap(AppConstants.spacingMedium),
            CustomTextField(
              textEditingController: _timeEditingController,
              label: StringConstants.time,
              isRequired: true,
              isEnabled: false,
            ),
            const Gap(AppConstants.spacingMedium),
            Align(
              alignment: Alignment.centerRight,
              child: CustomButton(
                radius: AppConstants.radiusSmall,
                title: StringConstants.addTask,
                onPressed: () {},
              ),
            ),
            const Gap(AppConstants.spacingMedium),
            const AnimatedTabBar(),
            const Gap(AppConstants.spacingMedium),
            CustomTextField(
              textEditingController: _commentsEditingController,
              label: StringConstants.comments,
              maxLines: 5,
            ),
            const Gap(AppConstants.spacingMedium),
            CustomButton(
              width: context.width,
              radius: AppConstants.radiusSmall,
              title: StringConstants.submit,
              onPressed: () {},
            )
          ],
        ),
      ),
    );
  }
}
