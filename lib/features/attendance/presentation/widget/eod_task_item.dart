import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/widget/data_card.dart';

class EodTaskItem extends StatelessWidget {
  final Tasks tasks;
  const EodTaskItem({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
      child: Slidable(
        endActionPane: ActionPane(motion: const ScrollMotion(), children: [
          SlidableAction(
            onPressed: (context) => context.read<AttendanceBloc>().add(DeleteTaskEvent(tasks.attendanceId ?? '', tasks.id ?? 0)),
            backgroundColor: context.colorScheme.error,
            foregroundColor: context.colorScheme.onPrimary,
            icon: Icons.delete,
            label: 'Delete',
          )
        ]),
        child: DataCard(
          color: context.colorScheme.primary,
          radius: 0,
          statusBadgeColor: Helper.statusBackgroundColor(tasks.status?.toLowerCase() ?? ''),
          cardTitle: "${tasks.title} (${tasks.assignedBy})",
          description: Text(
            tasks.description ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelSmall!.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.onPrimary),
          ),
          statusBadge: tasks.status.toString(),
        ),
      ),
    );
  }
}
