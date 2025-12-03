import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/data/models/expense_claim_model.dart';
import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, List<Expense>>> getExpense(int pageKey);
  Future<Either<Failure, ExpenseDetails>> getExpenseDetails(String requestId);
  Future<Either<Failure, List<ExpenseCategories>>> getExpenseType();
  Future<Either<Failure, void>> expenseClaim(ExpenseClaimModel expense);
}
