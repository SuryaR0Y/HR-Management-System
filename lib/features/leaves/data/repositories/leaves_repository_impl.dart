import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/data/datasources/leaves_remote_datasource.dart';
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
}
