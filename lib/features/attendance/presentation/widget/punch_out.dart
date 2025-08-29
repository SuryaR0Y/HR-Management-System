import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/attendance/presentation/widget/add_tasks.dart';
import 'package:hrmware/features/attendance/presentation/widget/eod_task_item.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';

class PunchOut extends StatefulWidget {
  const PunchOut({super.key});

  @override
  State<PunchOut> createState() => _PunchOutState();
}

class _PunchOutState extends State<PunchOut> {
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _commentsController = TextEditingController();
  late final AttendanceBloc attendanceBloc;
  bool punchOutStatus = false;
  bool punchInStatus = false;
  late String attendanceId;
  late String organizationId;
  late String employeeId;
  List<DropDownValueModel> employees = [];
  final GlobalKey<FormState> _commentsFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetAttendanceDetailsEvent());
    attendanceBloc.add(GetAllUsersEvent());
    super.initState();
  }

  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(
      context,
      AddTasks(
        employeeId: employeeId,
        attendanceId: attendanceId,
        organizationId: organizationId,
        employees: employees,
      ),
    );
  }

  void _punchOut() {
    attendanceBloc.add(PunchInOutEvent(_commentsController.text, false));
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
        if (state is AllUserLoaded) {
          employees = state.allUsers.entries.map((entry) => DropDownValueModel(name: entry.value, value: entry.key)).toList();
        }

        if (state is TaskDeleted) {
          context.showSnackBar(StringConstants.taskDeleted);
        }
        if (state is AttendanceDetails) {
          final timings = state.attendance.timings;
          final attendance = state.attendance.attendance;

          _dateController.text = timings.date ?? Helper.currentDate;
          _timeController.text = timings.outTime ?? Helper.currentTime;
          _commentsController.text = attendance.outComment ?? '';
          punchOutStatus = attendance.punchOutStatus ?? false;
          punchInStatus = attendance.punchInStatus ?? false;
          employeeId = attendance.employeeId ?? '';
          organizationId = attendance.organizationId ?? '';
          attendanceId = attendance.attendanceId ?? '';
          context.read<AttendanceBloc>().add(GetTaskListEvent(attendanceId));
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
                  textEditingController: _dateController,
                  label: StringConstants.date,
                  isRequired: true,
                  enabled: false,
                ),
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _timeController,
                  label: StringConstants.time,
                  isRequired: true,
                  enabled: false,
                ),
                const Gap(AppConstants.spacing15),
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomButton(
                    titleSize: AppConstants.fontSize12,
                    width: context.width * .30,
                    title: StringConstants.addTask,
                    isDisabled: !punchInStatus || punchOutStatus,
                    isLoading: state is AllUserLoading,
                    onPressed: () => _showBottomBar(context),
                  ),
                ),
                const Gap(AppConstants.spacing15),
                if (state is TaskListLoaded) ...[
                  Column(
                    children: [
                      if (state.list.isNotEmpty) ...[
                        ...state.list.map((item) => EodTaskItem(tasks: item))
                      ] else ...[
                        Center(
                            child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Text(
                            'No tasks added.',
                            style: context.textTheme.bodySmall!.copyWith(fontSize: 14),
                          ),
                        )),
                      ],
                    ],
                  )
                ] else ...[
                  Center(
                      child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No tasks fetched.',
                      style: context.textTheme.bodySmall!.copyWith(fontSize: 14),
                    ),
                  )),
                ],
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _commentsController,
                  label: StringConstants.comments,
                  maxLines: 5,
                  showDisableColor: punchOutStatus,
                  enabled: !punchOutStatus,
                  formKey: _commentsFormKey,
                  validation: (value) {
                    if (_commentsController.text.isEmpty) {
                      return StringConstants.enterComment;
                    }
                    return null;
                  },
                ),
                const Gap(AppConstants.spacing15),
                CustomButton(
                  title: StringConstants.submit,
                  isDisabled: !punchInStatus || punchOutStatus,
                  onPressed: () {
                    final commentsValidate = _commentsFormKey.currentState?.validate() ?? false;
                    if (commentsValidate) {
                      _punchOut();
                    }
                  },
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
