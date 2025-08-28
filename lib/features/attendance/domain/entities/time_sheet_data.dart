import 'package:equatable/equatable.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';

class TimeSheetData extends Equatable {
  final String? attendanceId;
  final String? date;
  final String? day;
  final String? inTime;
  final String? inComment;
  final String? punchOutDate;
  final String? outTime;
  final String? outComment;
  final int? timesheetEdited;
  final String? duration;
  final String? ot;
  final String? status;
  final List<TaskModel>? eodTasks;

  const TimeSheetData({
    this.attendanceId,
    this.date,
    this.day,
    this.inTime,
    this.inComment,
    this.punchOutDate,
    this.outTime,
    this.outComment,
    this.timesheetEdited,
    this.duration,
    this.ot,
    this.status,
    this.eodTasks,
  });

  @override
  List<Object?> get props => [
        attendanceId,
        date,
        day,
        inTime,
        inComment,
        punchOutDate,
        outTime,
        outComment,
        timesheetEdited,
        duration,
        ot,
        status,
        eodTasks,
      ];
}
