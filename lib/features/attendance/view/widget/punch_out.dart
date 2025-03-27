import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/model/key_value.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/view/widget/add_tasks.dart';
import 'package:hrmware/widget/animated_tab_bar.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/data_card.dart';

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

  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(context, const AddTasks());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Gap(AppConstants.spacing15),
            CustomTextField(
              textEditingController: _dateEditingController,
              label: StringConstants.date,
              isRequired: true,
              isEnabled: false,
            ),
            const Gap(AppConstants.spacing15),
            CustomTextField(
              textEditingController: _timeEditingController,
              label: StringConstants.time,
              isRequired: true,
              isEnabled: false,
            ),
            const Gap(AppConstants.spacing15),
            Align(
              alignment: Alignment.centerRight,
              child: CustomButton(
                radius: AppConstants.radius10,
                title: StringConstants.addTask,
                onPressed: () => _showBottomBar(context),
              ),
            ),
            const Gap(AppConstants.spacing15),
            AnimatedTabBar(
                colors: Helper.generateTaskColor(
                    Dummy.tasks, context.colorScheme.secondary),
                children: [
                  ...Dummy.tasks.map(
                    (item) => DataCard(
                      color: context.colorScheme.surfaceContainerLowest,
                      statusBadgeColor:
                          Helper.statusBackgroundColor(item['taskStatus']),
                      cardTitle: item['projectTitle'],
                      description: item['projectDescription'],
                      statusBadge: item['taskStatus'],
                      action: Icon(
                        Icons.edit_outlined,
                        color: context.colorScheme.secondary,
                        size: AppConstants.size16,
                      ),
                      data: [
                        KeyValue(key: "Assigned By", value: item['assignedBy']),
                        KeyValue(key: "Hours Taken", value: item['hoursTaken']),
                      ],
                    ),
                  )
                ]),
            const Gap(AppConstants.spacing15),
            CustomTextField(
              textEditingController: _commentsEditingController,
              label: StringConstants.comments,
              maxLines: 5,
            ),
            const Gap(AppConstants.spacing15),
            CustomButton(
              width: context.width,
              radius: AppConstants.radius10,
              title: StringConstants.submit,
              onPressed: () {},
            ),
            const Gap(AppConstants.spacing40),
          ],
        ),
      ),
    );
  }
}
