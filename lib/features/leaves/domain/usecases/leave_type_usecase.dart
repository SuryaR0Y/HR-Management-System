import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';

class LeaveTypeUsecase {
  final LeavesRepository repository;

  LeaveTypeUsecase(this.repository);

  Future<Either<Failure, List<LeaveType>>> execute() {
    return repository.getLeaveType();
  }
}
