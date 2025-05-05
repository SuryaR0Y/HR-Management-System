import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class DeleteTaskUseCase {
  final AttendanceRepository _attendanceRepository;
  DeleteTaskUseCase(this._attendanceRepository);

  Future<Either<Failure, void>> execute(String attendanceId, int taskId) {
    return _attendanceRepository.deleteTask(attendanceId, taskId);
  }
}
