import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';

class LeavesListUsecase {
  final LeavesRepository repository;

  LeavesListUsecase(this.repository);

  Future<Either<Failure, List<Leaves>>> execute(int pageKey) {
    return repository.getLeaves(pageKey);
  }
}
