import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/success/success.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, SuccessMessage>> punchInOut(
    String inComment,
    String outComment,
  );

  Future<Either<Failure, UserAttendance>> getAttendanceDetails();
}
