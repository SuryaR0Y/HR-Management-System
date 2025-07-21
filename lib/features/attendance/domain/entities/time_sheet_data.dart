import 'package:equatable/equatable.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';

class TimeSheetData extends Equatable {
  final String? attendanceId;
  final String? date;
  final String? day;
  final String? inTime;
  final String? inComment;
  final String? punchOutDate;
  final String? outTime;
  final String? duration;
  final String? ot;
  final String? status;
  final List<EodTaskModel>? eodTasks;

  const TimeSheetData({
    this.attendanceId,
    this.date,
    this.day,
    this.inTime,
    this.inComment,
    this.punchOutDate,
    this.outTime,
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
        duration,
        ot,
        status,
        eodTasks,
      ];
}
