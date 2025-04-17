import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/success/success.dart';
import 'package:hrmware/features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceRemoteDatasource _attendanceRemoteDatasource;
  AttendanceRepositoryImpl(this._attendanceRemoteDatasource);

  @override
  Future<Either<Failure, SuccessMessage>> punchInOut(
      String inComment, String outComment) async {
    try {
      final result =
          await _attendanceRemoteDatasource.punchInOut(inComment, outComment);
      return Right(result);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, UserAttendance>> getAttendanceDetails() async {
    try {
      final result = await _attendanceRemoteDatasource.getAttendanceDetails();
      return Right(result);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
