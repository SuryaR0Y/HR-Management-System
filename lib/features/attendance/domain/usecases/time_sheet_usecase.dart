import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';

class TimeSheetUsecase {
  final AttendanceRepository _attendanceRepository;
  TimeSheetUsecase(this._attendanceRepository);

  Future<Either<Failure, List<TimeSheetData>>> execute(int month, int year) {
    return _attendanceRepository.getTimeSheetDetails(month, year);
  }
}
