import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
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
import 'package:permission_handler/permission_handler.dart';

class PunchIn extends StatefulWidget {
  const PunchIn({super.key, required this.punchInStatus});

  final bool punchInStatus;

  @override
  State<PunchIn> createState() => _PunchInState();
}

class _PunchInState extends State<PunchIn> with WidgetsBindingObserver {
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _commentsController = TextEditingController();

  final FocusNode _commentsFocusNode = FocusNode();
  final GlobalKey<FormState> _commentsFormKey = GlobalKey<FormState>();

  dynamic _timings;
  dynamic _attendance;

  bool isLoading = false;

  bool isLocationPermissionDenied = false;
  bool isLocationServiceDisabled = false;

  @override
  void initState() {
    super.initState();
    context.read<AttendanceBloc>().add(GetAttendanceDetailsEvent());
    WidgetsBinding.instance.addObserver(this);
    checkLocationPermission();
    checkLocationService();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkLocationPermission();
      checkLocationService();
    }
  }

  @override
  void dispose() {
    _commentsFocusNode.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _punchIn() {
    final isValid = _commentsFormKey.currentState?.validate() ?? false;

    if (isValid) {
      context.loaderOverlay.show();
      context.read<AttendanceBloc>().add(PunchInOutEvent(_commentsController.text, true));
    }
  }

  void _updateUI(AttendanceDetails state) {
    _timings = state.attendance.timings;
    _attendance = state.attendance.attendance;

    _dateController.text = _timings.date ?? Helper.currentDate;
    _timeController.text = _timings.inTime ?? Helper.currentTime;
    _commentsController.text = _attendance.inComment ?? '';

    setState(() {});
  }

  Future<void> checkLocationPermission() async {
    final status = await Permission.location.status;

    if (status.isDenied || status.isPermanentlyDenied) {
      isLocationPermissionDenied = true;
    } else {
      isLocationPermissionDenied = false;
    }
  }

  Future<void> checkLocationService() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    setState(() {
      isLocationServiceDisabled = !serviceEnabled;
    });
  }

  Future<void> _handleLocationPermissionTap() async {
    final status = await Permission.location.status;

    if (status.isDenied) {
      final result = await Permission.location.request();

      if (result.isGranted) {
        setState(() {
          isLocationPermissionDenied = false;
        });
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is AttendanceLoading) {
          isLoading = true;
        }

        if (state is AttendanceDetails) {
          isLoading = false;
          _updateUI(state);
        }

        if (state is PunchInOutSuccess) {
          isLoading = false;
          context.loaderOverlay.hide();

          context.showSnackBar(state.message);

          // Refresh data after punch in
          context.read<AttendanceBloc>().add(GetAttendanceDetailsEvent());
        }

        if (state is AttendanceError) {
          isLoading = false;
          context.loaderOverlay.hide();

          context.showSnackBar(state.message);
        }
      },

      builder: (context, state) {
        DateTime currentDateTime = DateTime.now();

        if (_timings?.date != null) {
          try {
            currentDateTime = DateTime.parse(_timings.date);
          } catch (_) {}
        }

        final month = DateFormat('MMMM').format(currentDateTime);
        final day = DateFormat('dd').format(currentDateTime);
        final year = currentDateTime.year;
        final weekDay = DateFormat('EEEE').format(currentDateTime);

        final displayTime = Helper.extractTime(_timings?.inTime ?? Helper.currentTime);

        final meridiem = Helper.extractMeridiem(_timings?.inTime ?? Helper.currentTime);

        return Center(
          child: SingleChildScrollView(
            child: isLoading
                ? const Loader()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      isLocationPermissionDenied
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: InkWell(
                                onTap: () {
                                  _handleLocationPermissionTap();
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: ColorPalette.redContainer,
                                    border: Border.all(color: ColorPalette.error, width: 0.3),
                                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                                  ),
                                  child: const Text(
                                    'Location permission is turned off. Tap here to turn it on.',
                                    style: TextStyle(color: ColorPalette.error),
                                  ),
                                ),
                              ),
                            )
                          : isLocationServiceDisabled
                          ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: ColorPalette.redContainer,
                                  border: Border.all(color: ColorPalette.error, width: 0.3),
                                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                                ),
                                child: const Row(
                                  children: [
                                    Text('Please turn on your device location.', style: TextStyle(color: ColorPalette.error)),
                                    Spacer(),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox(),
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
                                    color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary,
                                    width: 10,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                padding: const EdgeInsets.all(65),
                                child: Column(
                                  children: [
                                    Text(displayTime, style: context.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
                                    Text(
                                      meridiem,
                                      style: context.textTheme.headlineSmall?.copyWith(
                                        color: widget.punchInStatus ? ColorPalette.label.withValues(alpha: 0.6) : context.colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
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
                        child: CustomButton(isDisabled: widget.punchInStatus, title: 'Punch In', onPressed: _punchIn),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
