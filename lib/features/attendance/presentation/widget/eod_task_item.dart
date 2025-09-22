import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/custom_badges.dart';

class EodTaskItem extends StatelessWidget {
  final Tasks tasks;
  final bool punchOutStatus;
  const EodTaskItem({super.key, required this.tasks, required this.punchOutStatus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
      child: Slidable(
          endActionPane: ActionPane(motion: const ScrollMotion(), children: [
            SlidableAction(
              onPressed:
                  punchOutStatus ? null : (context) => context.read<AttendanceBloc>().add(DeleteTaskEvent(tasks.attendanceId ?? '', tasks.id ?? 0)),
              backgroundColor: context.colorScheme.error,
              foregroundColor: context.colorScheme.onSecondary,
              icon: Icons.delete,
              label: 'Delete',
            )
          ]),
          child: Container(
            decoration: BoxDecoration(
                color: context.colorScheme.onSecondary,
                border: Border.all(
                  color: ColorPalette.border,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12))),
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Text(
                        tasks.title ?? '',
                        style: context.textTheme.headlineSmall?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    CustomBadges(
                      title: tasks.status ?? 'N/A',
                      borderRadius: AppConstants.radius8,
                      backGroundColor: tasks.status == 'Completed'
                          ? ColorPalette.approved
                          : tasks.status == 'In Progress'
                              ? ColorPalette.inProgress
                              : ColorPalette.primaryFixed,
                      textColor: context.colorScheme.secondary,
                    ),
                  ],
                ),
                const Gap(AppConstants.size10),
                Text(
                  'Assigned by : ${tasks.assignedBy}',
                  style: context.textTheme.labelMedium,
                )
              ],
            ),
          )),
    );
  }
}
