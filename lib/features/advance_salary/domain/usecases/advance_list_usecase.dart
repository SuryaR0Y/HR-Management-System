import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:hrmware/features/advance_salary/domain/repositories/advance_repository.dart';

class AdvanceListUsecase {
  final AdvanceRepository repository;

  AdvanceListUsecase(this.repository);

  Future<Either<Failure, List<Advance>>> execute(int pageKey) {
    return repository.getAdvance(pageKey);
  }
}
