import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/expense/data/models/expense_claim_model.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';

class ExpenseClaimUsecase {
  final ExpenseRepository _expenseRepository;
  ExpenseClaimUsecase(this._expenseRepository);

  Future<Either<Failure, void>> execute(ExpenseClaimModel expense) {
    return _expenseRepository.expenseClaim(expense);
  }
}
