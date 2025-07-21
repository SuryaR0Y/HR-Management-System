import 'package:hrmware/features/attendance/data/models/attendance_model.dart';
import 'package:hrmware/features/attendance/data/models/timings_model.dart';

class UserAttendance {
  final AttendanceModel attendance;
  final String? time;
  final TimingsModel timings;

  UserAttendance({required this.attendance, this.time, required this.timings});
}
