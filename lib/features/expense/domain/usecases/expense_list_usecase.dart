import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';

class ExpenseListUsecase {
  final ExpenseRepository repository;

  ExpenseListUsecase(this.repository);

  Future<Either<Failure, List<Expense>>> execute(int pageKey) {
    return repository.getExpense(pageKey);
  }
}
