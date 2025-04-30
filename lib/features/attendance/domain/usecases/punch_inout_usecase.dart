import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class PunchInoutUseCase {
  final AttendanceRepository _attendanceRepository;

  PunchInoutUseCase(this._attendanceRepository);

  Future<Either<Failure, void>> execute(String comment, bool isPunchIn) {
    return _attendanceRepository.punchInOut(comment, isPunchIn);
  }
}
