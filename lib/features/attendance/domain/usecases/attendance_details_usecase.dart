import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class AttendanceDetailsUseCase {
  final AttendanceRepository _attendanceRepository;
  AttendanceDetailsUseCase(this._attendanceRepository);

  Future<Either<Failure, UserAttendance>> execute() {
    return _attendanceRepository.getAttendanceDetails();
  }
}
