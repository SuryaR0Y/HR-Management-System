import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_divider.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:hrmware/widget/month_year_picker.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';

class TimeSheet extends StatefulWidget {
  const TimeSheet({super.key});

  @override
  State<TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<TimeSheet> {
  late final AttendanceBloc attendanceBloc;
  final List<TimeSheetData> timeSheetDataList = <TimeSheetData>[];
  final List<TaskModel> eodTaskList = <TaskModel>[];
  late DateTime selectedDate;
  final startYear = 2000;
  final endYear = 2100;
  String month = '';
  String year = '';
  final Set<int> expandedIndexes = {};

  // void _nextMonth() {
  //   setState(() {
  //     if (selectedDate.year == endYear && selectedDate.month == 12) return;
  //     selectedDate = DateTime(selectedDate.year, selectedDate.month + 1);

  //     _updateMonthYear();
  //   });
  // }

  void _nextMonth() {
    final now = DateTime.now();

    if (selectedDate.year >= now.year && selectedDate.month >= now.month) {
      return;
    } else {
      setState(() {
        selectedDate = DateTime(selectedDate.year, selectedDate.month + 1);
        _updateMonthYear();
      });
    }
  }

  void _previousMonth() {
    setState(() {
      if (selectedDate.year == startYear && selectedDate.month == 1) return;
      selectedDate = DateTime(selectedDate.year, selectedDate.month - 1);

      _updateMonthYear();
    });
  }

  void _updateMonthYear() {
    month = DateFormat.MMMM().format(selectedDate);
    year = DateFormat.y().format(selectedDate);
  }

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetTimeSheetEvent(DateTime.now().month, DateTime.now().year));
    selectedDate = DateTime.now();

    month = DateFormat.MMMM().format(selectedDate);
    year = DateFormat.y().format(selectedDate);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
        bloc: attendanceBloc,
        listener: (context, state) {
          if (state is TimeSheetLoaded) {
            final now = DateTime.now();
            final isCurrentMonth = selectedDate.month == now.month && selectedDate.year == now.year;

            final filteredList = state.list.where((item) {
              try {
                final itemDate = DateTime.parse(item.date!);
                if (isCurrentMonth) {
                  return !itemDate.isAfter(DateTime(now.year, now.month, now.day));
                }
                return true; // allow all for past months
              } catch (_) {
                return false;
              }
            }).toList();

            timeSheetDataList
              ..clear()
              ..addAll(filteredList);

            context.loaderOverlay.hide();
          }

          if (state is AttendanceError) {
            context.loaderOverlay.hide();
            context.showSnackBar(state.message);
          }
        },
        builder: (context, state) {
          return Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
              child: Column(
                children: [
                  const Gap(AppConstants.spacing10),
                  MonthYearPicker(
                    month: month,
                    year: year,
                    prevMonth: () {
                      _previousMonth();

                      attendanceBloc.add(GetTimeSheetEvent(Helper.monthStringToInt(month), int.parse(year)));
                    },
                    nextMonth: () {
                      _nextMonth();

                      attendanceBloc.add(GetTimeSheetEvent(Helper.monthStringToInt(month), int.parse(year)));
                    },
                  ),
                  const Gap(AppConstants.spacing10),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(children: [
                        if (state is AttendanceError) ...[
                          Center(
                            child: SizedBox(
                              height: context.height * .60,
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
                          )
                        ],
                        if (state is TimeSheetLoading) ...[
                          const Padding(
                            padding: EdgeInsets.only(top: 200),
                            child: Loader(),
                          )
                        ] else ...[
                          ...timeSheetDataList.asMap().entries.map((item) {
                            final index = item.key;
                            final isExpanded = expandedIndexes.contains(index);

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    if (isExpanded) {
                                      expandedIndexes.remove(index);
                                    } else {
                                      expandedIndexes.add(index);
                                    }
                                  });
                                },
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: context.colorScheme.onSecondary,
                                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                                      boxShadow: [
                                        BoxShadow(
                                          color: ColorPalette.label.withValues(alpha: 0.1),
                                          spreadRadius: 1,
                                          blurRadius: 5,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    padding: const EdgeInsets.all(15),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(item.value.day ?? '',
                                                    style: context.textTheme.labelMedium?.copyWith(
                                                      color: ColorPalette.label,
                                                      fontWeight: FontWeight.bold,
                                                    )),
                                                const Gap(AppConstants.spacing5),
                                                Text(
                                                  '${DateFormat('E').format(DateTime.parse(item.value.date!))}, ${DateFormat('MMMd').format(DateTime.parse(item.value.date!))}',
                                                  style: context.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                                                ),
                                                const Gap(AppConstants.spacing5),
                                                Text(
                                                  'Total hours : ${item.value.duration!.isEmpty ? 'N/A' : item.value.duration}',
                                                  style: context.textTheme.labelLarge?.copyWith(
                                                    color: ColorPalette.label,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            !isExpanded
                                                ? const Icon(
                                                    Icons.keyboard_arrow_down,
                                                    color: ColorPalette.label,
                                                    size: 26,
                                                  )
                                                : const Icon(
                                                    Icons.keyboard_arrow_up,
                                                    color: ColorPalette.label,
                                                    size: 26,
                                                  )
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                            isExpanded
                                                ? const CustomDivider(
                                                    dividerColor: ColorPalette.border,
                                                    thickness: 1,
                                                  )
                                                : const SizedBox(),
                                            isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                            isExpanded
                                                ? Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text('Punch In :',
                                                          style: context.textTheme.labelMedium?.copyWith(
                                                            fontSize: 14,
                                                            color: ColorPalette.label,
                                                            fontWeight: FontWeight.bold,
                                                          )),
                                                      Text(item.value.inTime ?? '',
                                                          style: context.textTheme.labelMedium?.copyWith(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w500,
                                                          ))
                                                    ],
                                                  )
                                                : const SizedBox(),
                                            isExpanded ? const Gap(AppConstants.spacing10) : const SizedBox(),
                                            isExpanded
                                                ? Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text('Punch Out :',
                                                          style: context.textTheme.labelMedium?.copyWith(
                                                            fontSize: 14,
                                                            color: ColorPalette.label,
                                                            fontWeight: FontWeight.bold,
                                                          )),
                                                      Text(item.value.outTime ?? '',
                                                          style: context.textTheme.labelMedium?.copyWith(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w500,
                                                          ))
                                                    ],
                                                  )
                                                : const SizedBox(),
                                            isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                            isExpanded
                                                ? const CustomDivider(
                                                    dividerColor: ColorPalette.border,
                                                    thickness: 1,
                                                  )
                                                : const SizedBox(),
                                            isExpanded ? const Gap(AppConstants.spacing5) : const SizedBox(),
                                            isExpanded
                                                ? Text(
                                                    'Tasks',
                                                    style: context.textTheme.headlineSmall?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                                                  )
                                                : const SizedBox(),
                                            if (item.value.eodTasks!.isEmpty && isExpanded) ...[
                                              Center(
                                                  child: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                child: Text(
                                                  'No tasks added.',
                                                  style: context.textTheme.bodySmall!.copyWith(fontSize: 14, color: ColorPalette.label),
                                                ),
                                              )),
                                            ],
                                            isExpanded
                                                ? Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
                                                    child: Column(
                                                      children: [
                                                        ...item.value.eodTasks!.map((item) => Padding(
                                                              padding: const EdgeInsets.only(bottom: 10),
                                                              child: Row(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  item.status == 'Completed'
                                                                      ? const Icon(
                                                                          Icons.domain_verification,
                                                                          color: ColorPalette.approved,
                                                                        )
                                                                      : item.status == 'In Progress'
                                                                          ? const Icon(
                                                                              Icons.timer_outlined,
                                                                              color: ColorPalette.inProgress,
                                                                            )
                                                                          : item.status == 'Started Working'
                                                                              ? const Icon(
                                                                                  Icons.radio_button_checked,
                                                                                  color: ColorPalette.primary,
                                                                                )
                                                                              : const Icon(
                                                                                  Icons.domain_verification,
                                                                                  color: ColorPalette.approved,
                                                                                ),
                                                                  const Gap(AppConstants.spacing10),
                                                                  Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Text(
                                                                        item.title ?? 'N/A',
                                                                        style: context.textTheme.labelLarge
                                                                            ?.copyWith(fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis),
                                                                      ),
                                                                      Text('${item.taskStartTime} - ${item.taskEndTime}',
                                                                          style: context.textTheme.labelMedium?.copyWith(
                                                                            color: ColorPalette.label,
                                                                          ))
                                                                    ],
                                                                  ),
                                                                  const Spacer(),
                                                                  Text(
                                                                    item.status ?? 'N/A',
                                                                    style: context.textTheme.labelMedium?.copyWith(
                                                                        color: item.status == 'Completed'
                                                                            ? ColorPalette.approved
                                                                            : item.status == 'In Progress'
                                                                                ? ColorPalette.inProgress
                                                                                : item.status == 'Started Working'
                                                                                    ? ColorPalette.primary
                                                                                    : ColorPalette.primary,
                                                                        fontWeight: FontWeight.bold),
                                                                  )
                                                                ],
                                                              ),
                                                            ))
                                                      ],
                                                    ),
                                                  )
                                                : const SizedBox(),
                                          ],
                                        )
                                      ],
                                    )),
                              ),
                            );
                          })
                        ],
                      ]),
                    ),
                  )
                ],
              ));
        });
  }
}
