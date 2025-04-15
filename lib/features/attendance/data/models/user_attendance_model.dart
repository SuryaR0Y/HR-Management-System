import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';

class UserAttendanceModel extends UserAttendance {
  const UserAttendanceModel({
    super.attendance,
    super.time,
    super.timings,
    super.assignedBy,
    super.eodTaskTypes,
    super.allTaskDetails,
  });

  factory UserAttendanceModel.fromJson(Map<String, dynamic> json) {
    return UserAttendanceModel(
      attendance: json['attendance'] != null
          ? Attendance.fromJson(json['attendance'] as Map<String, dynamic>)
          : null,
      time: json['time'] as String?,
      timings: json['timings'] != null
          ? Timings.fromJson(json['timings'] as Map<String, dynamic>)
          : null,
      assignedBy: json['assigned_by'] != null
          ? Map<String, String>.from(json['assigned_by'] as Map)
          : null,
      eodTaskTypes: json['eod_task_types'] != null
          ? EodTaskTypes.fromJson(
              json['eod_task_types'] as Map<String, dynamic>)
          : null,
      allTaskDetails: (json['all_task_details'] as List<dynamic>?)?.map((e) {
        return AllTaskDetails.fromJson(e as Map<String, dynamic>);
      }).toList(),
    );
  }
}
