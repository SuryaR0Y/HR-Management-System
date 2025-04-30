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
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _commentsController = TextEditingController();
  late final AttendanceBloc attendanceBloc;
  late final bool punchOutStatus;
  late String attendanceId;
  late String organizationId;
  late String employeeId;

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
          organizationId: organizationId),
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
        if (state is AllUserError) {
          context.showSnackBar(state.message);
        }
        if (state is AttendanceDetails) {
          final timings = state.attendance.timings;
          final attendance = state.attendance.attendance;

          _dateController.text = timings.date ?? Helper.currentDate;
          _timeController.text = timings.outTime ?? Helper.currentTime;
          _commentsController.text = attendance.inComment ?? '';
          punchOutStatus = attendance.punchOutStatus ?? false;
          employeeId = attendance.employeeId ?? '';
          organizationId = attendance.organizationId ?? '';
          attendanceId = attendance.attendanceId ?? '';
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
                    isLoading: state is AllUserLoading,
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
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _commentsController,
                  label: StringConstants.comments,
                  maxLines: 5,
                  enabled: true,
                ),
                const Gap(AppConstants.spacing15),
                CustomButton(
                  title: StringConstants.submit,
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
