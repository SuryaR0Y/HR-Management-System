import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:loader_overlay/loader_overlay.dart';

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
  bool punchInStatus = false;
  final GlobalKey<FormState> _commentsFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    //Getting user attendance details like tasks, punch in and punch out details etc..
    context.read<AttendanceBloc>().add(GetAttendanceDetailsEvent());
    super.initState();
  }

  @override
  void dispose() {
    _commentsFocusNode.dispose();
    super.dispose();
  }

  void _punchIn() {
    context.loaderOverlay.show();
    context.read<AttendanceBloc>().add(PunchInOutEvent(_commentsController.text, true));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is PunchInOutSuccess) {
          context.loaderOverlay.hide();
          context.showSnackBar(state.message);
        }

        if (state is AttendanceError) {
          context.loaderOverlay.hide();
          context.showSnackBar(state.message);
        }
      },
      builder: (context, state) {
        if (state is AttendanceDetails) {
          final timings = state.attendance.timings;
          final attendance = state.attendance.attendance;

          _dateController.text = timings.date ?? Helper.currentDate;
          _timeController.text = timings.inTime ?? Helper.currentTime;
          _commentsController.text = attendance.inComment ?? '';
          punchInStatus = attendance.punchInStatus ?? false;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _dateController,
                    label: StringConstants.date,
                    isRequired: true,
                    showDisableColor: true,
                    enabled: false,
                  ),
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _timeController,
                    label: StringConstants.time,
                    isRequired: true,
                    showDisableColor: true,
                    enabled: false,
                  ),
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _commentsController,
                    label: StringConstants.comments,
                    maxLines: 5,
                    showDisableColor: punchInStatus,
                    enabled: !punchInStatus,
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
                    isDisabled: punchInStatus,
                    title: StringConstants.submit,
                    onPressed: () {
                      final commentsValidate = _commentsFormKey.currentState?.validate() ?? false;
                      if (commentsValidate) {
                        _punchIn();
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        } else if (state is AttendanceLoading) {
          return const Loader();
        }
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacing15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _dateController,
                  label: StringConstants.date,
                  isRequired: true,
                  showDisableColor: true,
                  enabled: false,
                ),
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _timeController,
                  label: StringConstants.time,
                  isRequired: true,
                  showDisableColor: true,
                  enabled: false,
                ),
                const Gap(AppConstants.spacing15),
                CustomTextField(
                  textEditingController: _commentsController,
                  label: StringConstants.comments,
                  maxLines: 5,
                  showDisableColor: punchInStatus,
                  enabled: !punchInStatus,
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
                  isDisabled: punchInStatus,
                  title: StringConstants.submit,
                  onPressed: () {
                    final commentsValidate = _commentsFormKey.currentState?.validate() ?? false;
                    if (commentsValidate) {
                      _punchIn();
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
