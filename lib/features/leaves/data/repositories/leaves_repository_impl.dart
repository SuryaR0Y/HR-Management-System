import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/data/datasources/leaves_remote_datasource.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_details.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';

class LeavesRepositoryImpl implements LeavesRepository {
  final LeavesRemoteDatasource _leavesRemoteDatasource;
  LeavesRepositoryImpl(this._leavesRemoteDatasource);

  @override
  Future<Either<Failure, List<Leaves>>> getLeaves(int pageKey) async {
    try {
      final List<Leaves> leaves = await _leavesRemoteDatasource.getLeaves(pageKey);

      return Right(leaves);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> applyLeaves(ApplyLeavesModel leaves) async {
    try {
      await _leavesRemoteDatasource.applyLeaves(leaves);
      return const Right(null);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, LeaveDetails>> getLeaveDetails(String leaveApplicationId) async {
    try {
      final LeaveDetails leaveDetails = await _leavesRemoteDatasource.getLeaveDetails(leaveApplicationId);

      return Right(leaveDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LeaveType>>> getLeaveType() async {
    try {
      final List<LeaveType> leaveType = await _leavesRemoteDatasource.getLeaveType();

      return Right(leaveType);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
