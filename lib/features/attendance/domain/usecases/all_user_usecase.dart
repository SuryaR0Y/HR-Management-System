import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class AllUserUseCase {
  final AttendanceRepository _attendanceRepository;
  AllUserUseCase(this._attendanceRepository);

  Future<Either<Failure, Map<String, dynamic>>> execute() {
    return _attendanceRepository.getAllUsers();
  }
}
