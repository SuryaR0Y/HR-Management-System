import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_details.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';

class LeaveDetailsUsecase {
  final LeavesRepository repository;

  LeaveDetailsUsecase(this.repository);

  Future<Either<Failure, LeaveDetails>> execute(String leaveApplicationId) {
    return repository.getLeaveDetails(leaveApplicationId);
  }
}
