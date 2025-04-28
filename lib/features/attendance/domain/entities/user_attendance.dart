import 'package:hrmware/features/attendance/domain/entities/attendance.dart';
import 'package:hrmware/features/attendance/domain/entities/timings.dart';

class UserAttendance {
  final Attendance attendance;
  final String? time;
  final Timings timings;

  UserAttendance({required this.attendance, this.time, required this.timings});
}
