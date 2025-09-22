import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceRemoteDatasource _attendanceRemoteDatasource;
  AttendanceRepositoryImpl(this._attendanceRemoteDatasource);

  @override
  Future<Either<Failure, void>> punchInOut(String comment, bool isPunchIn) async {
    try {
      await _attendanceRemoteDatasource.punchInOut(comment, isPunchIn);
      return const Right(null);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, UserAttendance>> getAttendanceDetails() async {
    try {
      final result = await _attendanceRemoteDatasource.getAttendanceDetails();
      return Right(result);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getAllUsers() async {
    try {
      final result = await _attendanceRemoteDatasource.getAllUsers();
      return Right(result);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, void>> saveEodTask(EodTaskModel task) async {
    try {
      await _attendanceRemoteDatasource.saveEodTask(task);
      return const Right(null);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, List<Tasks>>> getTask(String attendanceId) async {
    try {
      final result = await _attendanceRemoteDatasource.getTask(attendanceId);

      return Right(result);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String attendanceId, int taskId) async {
    try {
      await _attendanceRemoteDatasource.deleteTask(attendanceId, taskId);
      return const Right(null);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, List<TimeSheetData>>> getTimeSheetDetails(int month, int year) async {
    try {
      final result = await _attendanceRemoteDatasource.getTimeSheet(month, year);
      return Right(result);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }
}
