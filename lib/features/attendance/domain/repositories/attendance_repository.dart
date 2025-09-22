import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, void>> punchInOut(String comment, bool isPunchIn);
  Future<Either<Failure, UserAttendance>> getAttendanceDetails();
  Future<Either<Failure, Map<String, dynamic>>> getAllUsers();
  Future<Either<Failure, void>> saveEodTask(EodTaskModel task);
  Future<Either<Failure, List<Tasks>>> getTask(String attendanceId);
  Future<Either<Failure, void>> deleteTask(String attendanceId, int taskId);
  Future<Either<Failure, List<TimeSheetData>>> getTimeSheetDetails(int month, int year);
}
