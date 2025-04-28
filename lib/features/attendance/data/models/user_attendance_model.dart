import 'package:hrmware/features/attendance/data/models/attendance_model.dart';
import 'package:hrmware/features/attendance/data/models/timings_model.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserAttendanceModel extends UserAttendance {
  UserAttendanceModel({
    required super.attendance,
    super.time,
    required super.timings,
  });

  factory UserAttendanceModel.fromJson(Map<String, dynamic> json) {
    return UserAttendanceModel(
      attendance: AttendanceModel.fromJson(json['attendance']),
      time: json['time'],
      timings: TimingsModel.fromJson(json['timings']),
    );
  }
}
