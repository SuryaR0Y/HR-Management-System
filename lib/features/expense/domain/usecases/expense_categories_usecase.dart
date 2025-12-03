import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';

class ExpenseCategoriesUsecase {
  final ExpenseRepository repository;

  ExpenseCategoriesUsecase(this.repository);

  Future<Either<Failure, List<ExpenseCategories>>> execute() {
    return repository.getExpenseType();
  }
}
