import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_details.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';

abstract class LeavesRepository {
  Future<Either<Failure, List<Leaves>>> getLeaves(int pageKey);
  Future<Either<Failure, void>> applyLeaves(ApplyLeavesModel leaves);
  Future<Either<Failure, LeaveDetails>> getLeaveDetails(String leaveApplicationId);
  Future<Either<Failure, List<LeaveType>>> getLeaveType();
}
