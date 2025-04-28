import 'package:hrmware/features/attendance/domain/entities/attendance.dart';
import 'package:json_annotation/json_annotation.dart';
part 'attendance_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AttendanceModel extends Attendance {
  const AttendanceModel(
      {required super.id,
      required super.organizationId,
      required super.attendanceId,
      required super.employeeId,
      required super.inComment,
      required super.outComment,
      required super.inIp,
      required super.geoLocation,
      required super.createdAt,
      required super.updatedAt,
      required super.lastUpdatedBy,
      required super.createdBy,
      required super.timeSheetEdited,
      required super.punchInStatus,
      required super.punchOutStatus});

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);
}
