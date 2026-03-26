import 'package:dropdown_textfield/dropdown_textfield.dart';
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
import 'package:hrmware/features/attendance/presentation/widget/add_tasks.dart';
import 'package:hrmware/features/attendance/presentation/widget/eod_task_item.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_text_field.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:permission_handler/permission_handler.dart';

class PunchOut extends StatefulWidget {
  const PunchOut({super.key, required this.punchInStatus, required this.punchOutStatus});

  final bool punchOutStatus;
  final bool punchInStatus;

  @override
  State<PunchOut> createState() => _PunchOutState();
}

class _PunchOutState extends State<PunchOut> with WidgetsBindingObserver {
  final _commentsController = TextEditingController();
  late final AttendanceBloc attendanceBloc;
  late String attendanceId;
  late String organizationId;
  late String employeeId;
  String inTime = '';
  String outTime = '';
  String totalHours = '';
  List<DropDownValueModel> employees = [];
  final GlobalKey<FormState> _commentsFormKey = GlobalKey<FormState>();
  bool isLocationPermissionDenied = false;
  bool isLocationServiceDisabled = false;

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetAttendanceDetailsEvent());
    attendanceBloc.add(GetAllUsersEvent());
    WidgetsBinding.instance.addObserver(this);
    checkLocationPermission();
    checkLocationService();
    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkLocationPermission(); // Re-check when coming back from settings
      checkLocationService();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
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

  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(
      context,
      AddTasks(employeeId: employeeId, attendanceId: attendanceId, organizationId: organizationId, employees: employees),
    );
  }

  void _punchOut() {
    context.loaderOverlay.show();
    attendanceBloc.add(PunchInOutEvent(_commentsController.text, false));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is AttendanceError) {
          context.loaderOverlay.hide();
          context.showSnackBar(state.message);
        }
        if (state is PunchInOutSuccess) {
          context.loaderOverlay.hide();
          context.showSnackBar(state.message);
        }
        if (state is AllUserLoaded) {
          context.loaderOverlay.hide();
          employees = state.allUsers.entries.map((entry) => DropDownValueModel(name: entry.value, value: entry.key)).toList();
        }

        if (state is TaskDeleted) {
          context.loaderOverlay.hide();
          context.showSnackBar(StringConstants.taskDeleted);
        }
        if (state is AttendanceDetails) {
          context.loaderOverlay.hide();

          final timings = state.attendance.timings;
          final attendance = state.attendance.attendance;

          inTime = timings.inTime ?? '';
          outTime = timings.outTime ?? '';
          totalHours = Helper.getTimeDifference(inTime, outTime);
          employeeId = attendance.employeeId ?? '';
          organizationId = attendance.organizationId ?? '';
          attendanceId = attendance.attendanceId ?? '';
          _commentsController.text = attendance.outComment ?? '';
          context.read<AttendanceBloc>().add(GetTaskListEvent(attendanceId));
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            attendanceBloc.add(GetAttendanceDetailsEvent());
            attendanceBloc.add(GetAllUsersEvent());
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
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
                      ? Container(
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
                        )
                      : const SizedBox(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colorScheme.onSecondary,
                        border: Border.all(color: ColorPalette.border),
                        borderRadius: const BorderRadius.all(Radius.circular(12)),
                      ),
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Punched in at', style: context.textTheme.labelLarge?.copyWith(color: ColorPalette.label)),
                              Text('Total Hours', style: context.textTheme.labelLarge?.copyWith(color: ColorPalette.label)),
                            ],
                          ),
                          const Gap(AppConstants.spacing5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(inTime, style: context.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text(totalHours, style: context.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Todays Tasks',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => !widget.punchInStatus || widget.punchOutStatus ? null : _showBottomBar(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: !widget.punchInStatus || widget.punchOutStatus
                              ? ColorPalette.label.withValues(alpha: 0.6)
                              : context.colorScheme.primary,
                          foregroundColor: context.colorScheme.onSecondary,
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(8),
                        ),
                        child: const Icon(Icons.add, size: 28),
                      ),
                    ],
                  ),
                  const Gap(AppConstants.spacing10),
                  if (state is TaskListLoaded) ...[
                    Column(
                      children: [
                        if (state.list.isNotEmpty) ...[
                          ...state.list.map((item) => EodTaskItem(tasks: item, punchOutStatus: !widget.punchInStatus || widget.punchOutStatus)),
                        ] else ...[
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Text('No tasks added.', style: context.textTheme.bodySmall!.copyWith(fontSize: 14)),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ] else ...[
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Text('', style: context.textTheme.bodySmall!.copyWith(fontSize: 14)),
                      ),
                    ),
                  ],
                  const Gap(AppConstants.spacing15),
                  CustomTextField(
                    textEditingController: _commentsController,
                    label: StringConstants.comments,
                    maxLines: 1,
                    showDisableColor: (!widget.punchInStatus || widget.punchOutStatus),
                    enabled: !(!widget.punchInStatus || widget.punchOutStatus),
                    formKey: _commentsFormKey,
                    validation: (value) {
                      if (_commentsController.text.isEmpty) {
                        return StringConstants.enterComment;
                      }
                      return null;
                    },
                  ),
                  const Gap(AppConstants.spacing40),
                  CustomButton(
                    title: 'Punch Out',
                    isDisabled: !widget.punchInStatus || widget.punchOutStatus,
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
          ),
        );
      },
    );
  }
}
