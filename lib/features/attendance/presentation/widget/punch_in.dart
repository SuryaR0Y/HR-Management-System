import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';

class PunchIn extends StatefulWidget {
  const PunchIn({super.key, required this.punchInStatus});

  final bool punchInStatus;

  @override
  State<PunchIn> createState() => _PunchInState();
}

class _PunchInState extends State<PunchIn> {
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _commentsController = TextEditingController();
  final FocusNode _commentsFocusNode = FocusNode();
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

          DateTime punchInDateTime;
          try {
            punchInDateTime = DateTime.parse(timings.date ?? Helper.currentDate);
          } catch (_) {
            punchInDateTime = DateTime.now();
          }
          final month = DateFormat('MMMM').format(punchInDateTime);
          final day = DateFormat('dd').format(punchInDateTime);
          final year = punchInDateTime.year;
          final weekDay = DateFormat('EEEE').format(punchInDateTime);

          return Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacing15),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('$weekDay, ', style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                              Text('$month ', style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                              Text('$day, ', style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                              Text('$year', style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                            ],
                          ),
                          const Gap(AppConstants.spacing20),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary, width: 10),
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(65),
                            child: Column(
                              children: [
                                Text(
                                  Helper.extractTime(timings.inTime ?? Helper.currentTime),
                                  style: context.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  Helper.extractMeridiem(timings.inTime ?? Helper.currentTime),
                                  style: context.textTheme.headlineSmall?.copyWith(
                                      color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          const Gap(AppConstants.spacing20),
                          CustomTextField(
                            textEditingController: _commentsController,
                            label: 'Add a comment',
                            maxLines: 1,
                            showDisableColor: widget.punchInStatus,
                            enabled: !widget.punchInStatus,
                            formKey: _commentsFormKey,
                            validation: (value) {
                              if (_commentsController.text.isEmpty) {
                                return StringConstants.enterComment;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  Padding(
                    padding: const EdgeInsets.all(AppConstants.spacing15),
                    child: CustomButton(
                      isDisabled: widget.punchInStatus,
                      title: 'Punch In',
                      onPressed: () {
                        final commentsValidate = _commentsFormKey.currentState?.validate() ?? false;
                        if (commentsValidate) {
                          _punchIn();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        } else if (state is AttendanceLoading) {
          return const Loader();
        } else if (state is AttendanceError) {
          return Center(
            child: SizedBox(
              height: context.height * .80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StringConstants.somethingWentWrong,
                    style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    StringConstants.unknownError,
                    style: context.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }
        return Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacing15),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('${DateFormat('EEEE').format(DateTime.now())}, ',
                                style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                            Text('${DateFormat('MMMM').format(DateTime.now())} ',
                                style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                            Text('${DateFormat('dd').format(DateTime.now())}, ',
                                style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                            Text('${DateTime.now().year}', style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: ColorPalette.label)),
                          ],
                        ),
                        const Gap(AppConstants.spacing20),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary, width: 10),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(65),
                          child: Column(
                            children: [
                              Text(
                                '00:00',
                                style: context.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'AM/PM',
                                style: context.textTheme.headlineSmall?.copyWith(
                                    color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        const Gap(AppConstants.spacing20),
                        CustomTextField(
                          textEditingController: _commentsController,
                          label: 'Add a comment',
                          maxLines: 1,
                          showDisableColor: widget.punchInStatus,
                          enabled: !widget.punchInStatus,
                          formKey: _commentsFormKey,
                          validation: (value) {
                            if (_commentsController.text.isEmpty) {
                              return StringConstants.enterComment;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const Gap(AppConstants.spacing10),
                Padding(
                  padding: const EdgeInsets.all(AppConstants.spacing15),
                  child: CustomButton(
                    isDisabled: widget.punchInStatus,
                    title: 'Punch In',
                    onPressed: () {
                      final commentsValidate = _commentsFormKey.currentState?.validate() ?? false;
                      if (commentsValidate) {
                        _punchIn();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
