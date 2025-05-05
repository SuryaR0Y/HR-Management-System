import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';

class GetTaskUseCase {
  final AttendanceRepository _attendanceRepository;
  GetTaskUseCase(this._attendanceRepository);

  Future<Either<Failure, List<Tasks>>> execute(String attendanceId) {
    return _attendanceRepository.getTask(attendanceId);
  }
}
