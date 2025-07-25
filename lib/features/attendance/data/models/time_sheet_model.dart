import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'time_sheet_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TimeSheetModel extends TimeSheetData {
  const TimeSheetModel({
    super.attendanceId,
    super.date,
    super.day,
    super.inTime,
    super.inComment,
    super.punchOutDate,
    super.outTime,
    super.outComment,
    super.timesheetEdited,
    super.duration,
    super.ot,
    super.status,
    super.eodTasks,
  });

  factory TimeSheetModel.fromJson(Map<String, dynamic> json) => _$TimeSheetModelFromJson(json);
}
