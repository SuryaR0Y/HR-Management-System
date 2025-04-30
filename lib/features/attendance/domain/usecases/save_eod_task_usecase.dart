import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class SaveEodTaskUseCase {
  final AttendanceRepository _attendanceRepository;
  SaveEodTaskUseCase(this._attendanceRepository);

  Future<Either<Failure, void>> execute(EodTaskModel task) {
    return _attendanceRepository.saveEodTask(task);
  }
}
