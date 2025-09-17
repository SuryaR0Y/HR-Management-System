import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/animated_tab_bar.dart';
import 'package:hrmware/widget/card_small_info_view.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:loader_overlay/loader_overlay.dart';

class TimeSheetDayView extends StatefulWidget {
  const TimeSheetDayView({super.key, required this.selectedDay});

  final DateTime selectedDay;

  @override
  State<TimeSheetDayView> createState() => _TimeSheetDayViewState();
}

class _TimeSheetDayViewState extends State<TimeSheetDayView> {
  late final AttendanceBloc attendanceBloc;
  final List<TaskModel> eodTaskList = <TaskModel>[];

  @override
  void initState() {
    attendanceBloc = context.read<AttendanceBloc>();
    attendanceBloc.add(GetTimeSheetEvent(widget.selectedDay.month, widget.selectedDay.year));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(listener: (context, state) {
      if (state is TimeSheetLoading) {
        context.loaderOverlay.show();
      }
      if (state is TimeSheetLoaded) {
        final dayTasksData = state.list
            .firstWhere(
              (element) => Helper.parseCustomDate(element.date ?? '') == widget.selectedDay,
            )
            .eodTasks;

        setState(() {
          eodTaskList
            ..clear()
            ..addAll(dayTasksData ?? []);
        });
        context.loaderOverlay.hide();
      }

      if (state is AttendanceError) {
        context.loaderOverlay.hide();
        context.showSnackBar(state.message);
      }
    }, builder: (context, state) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),
              if (state is TimeSheetLoaded) ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppConstants.radius10), color: context.colorScheme.primary),
                  child: Column(children: [
                    CardSmallInfoView(
                      heading: 'In Time',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).inTime
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'Out Time',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).outTime
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'Out Date',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).punchOutDate
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'In Comment',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).inComment
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'Out Comment',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).outComment
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'Duration(Hours)',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).duration
                          : '-',
                    ),
                    CardSmallInfoView(
                      heading: 'Over Time(Hours)',
                      desc: state.list.isNotEmpty
                          ? state.list.firstWhere(
                              (element) {
                                return Helper.parseCustomDate(element.date ?? '') == widget.selectedDay;
                              },
                            ).ot
                          : '-',
                      showDivider: false,
                    ),
                  ]),
                ),
              ] else ...[
                const Text('N/A')
              ],
              const Gap(20),
              Text('EOD', style: context.textTheme.titleMedium),
              const Gap(5),
              eodTaskList.isNotEmpty
                  ? AnimatedTabBar(colors: Helper.generateTaskColor(eodTaskList, context.colorScheme.primary), children: [
                      ...eodTaskList.map(
                        (item) => DataCard(
                          color: context.colorScheme.surfaceContainerLowest,
                          statusBadgeColor: Helper.statusBackgroundColor(item.status ?? ''),
                          cardTitle: item.title ?? '',
                          description: Text(
                            item.description ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.primary),
                          ),
                          statusBadge: item.status ?? '',
                          titleColor: context.colorScheme.primary,
                          descColor: context.colorScheme.primary,
                          // data: [
                          //   KeyValue(key: "Assigned By", value: item['assignedBy']),
                          //   KeyValue(key: "Hours Taken", value: item['hoursTaken']),
                          // ],
                        ),
                      )
                    ])
                  : const Text('No tasks found'),
              const Gap(20),
            ],
          ),
        ),
      );
    });
  }
}
