import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';

abstract class LeavesRepository {
  Future<Either<Failure, List<Leaves>>> getLeaves(int pageKey);
}
