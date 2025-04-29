import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/attendance/presentation/widget/add_tasks.dart';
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
    _dateEditingController.text =
        Helper.getFormattedDate(DateTime.now().toString());
    _timeEditingController.text = Helper.currentTime;
    _commentsEditingController.text = '';
    super.initState();
  }

  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(context, const AddTasks());
  }

  void _punchOut() {
    context
        .read<AttendanceBloc>()
        .add(PunchInOutEvent('', _commentsEditingController.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is AttendanceError) {
          context.showSnackBar(state.message);
        }
        if (state is PunchInOutSuccess) {
          context.showSnackBar(state.message);
        }
        if (state is AttendanceDetails) {
          // _commentsEditingController.text =
          //     state.attendance?.attendance.outComment!;
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacing10),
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
                    titleSize: AppConstants.fontSize12,
                    width: context.width * .30,
                    title: StringConstants.addTask,
                    onPressed: () => _showBottomBar(context),
                  ),
                ),
                const Gap(AppConstants.spacing15),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      ...Dummy.tasks.map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: AppConstants.spacing5),
                          child: Slidable(
                            endActionPane: ActionPane(
                                motion: const ScrollMotion(),
                                children: [
                                  SlidableAction(
                                    onPressed: (context) => print(""),
                                    backgroundColor: Color(0xFFFE4A49),
                                    foregroundColor: Colors.white,
                                    icon: Icons.delete,
                                    label: 'Delete',
                                  )
                                ]),
                            child: DataCard(
                              color: context.colorScheme.primary,
                              radius: 0,
                              statusBadgeColor: Helper.statusBackgroundColor(
                                  item['taskStatus']),
                              cardTitle:
                                  "${item['projectTitle']} (${item['assignedBy']})",
                              description: item['projectDescription'],
                              statusBadge: item['taskStatus'],
                              extra: item['hoursTaken'],
                              action: Icon(
                                Icons.edit_outlined,
                                color: context.colorScheme.onPrimary,
                                size: AppConstants.size16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _commentsEditingController,
                  label: StringConstants.comments,
                  maxLines: 5,
                  isEnabled: true,
                ),
                const Gap(AppConstants.spacing15),
                CustomButton(
                  title: StringConstants.submit,
                  isLoading: state is AttendanceLoading,
                  isDisabled: true,
                  onPressed: _punchOut,
                ),
                const Gap(AppConstants.spacing40),
              ],
            ),
          ),
        );
      },
    );
  }
}
