import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/data/datasources/expense_remote_datasource.dart';
import 'package:hrmware/features/expense/data/models/expense_claim_model.dart';
import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseRemoteDatasource _expenseRemoteDatasource;
  ExpenseRepositoryImpl(this._expenseRemoteDatasource);

  @override
  Future<Either<Failure, List<Expense>>> getExpense(int pageKey) async {
    try {
      final List<Expense> expense = await _expenseRemoteDatasource.getExpense(pageKey);

      return Right(expense);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, ExpenseDetails>> getExpenseDetails(String requestId) async {
    try {
      final ExpenseDetails expenseDetails = await _expenseRemoteDatasource.getExpenseDetails(requestId);

      return Right(expenseDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ExpenseCategories>>> getExpenseType() async {
    try {
      final List<ExpenseCategories> leaveType = await _expenseRemoteDatasource.getExpenseType();

      return Right(leaveType);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> expenseClaim(ExpenseClaimModel expense) async {
    try {
      await _expenseRemoteDatasource.expenseClaim(expense);
      return const Right(null);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
