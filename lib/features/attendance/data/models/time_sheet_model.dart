import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'time_sheet_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TimeSheetModel extends TimeSheetData {
  const TimeSheetModel({
    required super.attendanceId,
    required super.date,
    required super.day,
    required super.inTime,
    required super.inComment,
    required super.punchOutDate,
    required super.outTime,
    required super.duration,
    required super.ot,
    required super.status,
    required super.eodTasks,
  });

  factory TimeSheetModel.fromJson(Map<String, dynamic> json) => _$TimeSheetModelFromJson(json);
}
