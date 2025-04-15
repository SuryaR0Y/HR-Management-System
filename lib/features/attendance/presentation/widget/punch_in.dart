import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/loader.dart';

class PunchIn extends StatefulWidget {
  const PunchIn({super.key});

  @override
  State<PunchIn> createState() => _PunchInState();
}

class _PunchInState extends State<PunchIn> {
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _commentsController = TextEditingController();
  final FocusNode _commentsFocusNode = FocusNode();

  @override
  void initState() {
    _dateController.text = Helper.getFormattedDate(DateTime.now().toString());
    _timeController.text = Helper.currentTime;

    super.initState();
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    _commentsController.dispose();
    _commentsFocusNode.dispose();
    super.dispose();
  }

  void _punchIn() {
    context.read<AttendanceBloc>().add(
          PunchInOutEvent(_commentsController.text, ''),
        );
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
          final Timings timings = state.attendance.timings!;
          final Attendance attendance = state.attendance.attendance!;

          _dateController.text = timings.date ?? '';
          _timeController.text = timings.inTime ?? '';
          _commentsController.text = attendance.inComment ?? '';
        }
      },
      builder: (context, state) {
        if (state is AttendanceInitialLoading) {
          return const Loader();
        }

        return Padding(
          padding: const EdgeInsets.all(AppConstants.spacing15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _dateController,
                label: StringConstants.date,
                isRequired: true,
                isEnabled: false,
              ),
              const Gap(AppConstants.spacing15),
              CustomTextField(
                textEditingController: _timeController,
                label: StringConstants.time,
                isRequired: true,
                isEnabled: false,
              ),
              const Gap(AppConstants.spacing15),
              // CustomTextField(
              //   textEditingController: _commentsController,
              //   label: StringConstants.comments,
              //   maxLines: 5,
              //   isEnabled: attendance.punchInStatus,
              // ),
              // const Gap(AppConstants.spacing15),
              // CustomButton(
              //   isDisabled: attendance.punchInStatus,
              //   isLoading: state is AttendanceLoading,
              //   title: StringConstants.submit,
              //   onPressed: _punchIn,
              // )
            ],
          ),
        );
      },
    );
  }
}
