import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';

class ExpenseDetailsUsecase {
  final ExpenseRepository repository;

  ExpenseDetailsUsecase(this.repository);

  Future<Either<Failure, ExpenseDetails>> execute(String requestId) {
    return repository.getExpenseDetails(requestId);
  }
}
