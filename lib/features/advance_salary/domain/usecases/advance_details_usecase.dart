import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance_details.dart';
import 'package:hrmware/features/advance_salary/domain/repositories/advance_repository.dart';

class AdvanceDetailsUsecase {
  final AdvanceRepository repository;

  AdvanceDetailsUsecase(this.repository);

  Future<Either<Failure, AdvanceDetails>> execute(String requestId) {
    return repository.getAdvanceDetails(requestId);
  }
}
