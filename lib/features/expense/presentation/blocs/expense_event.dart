part of 'expense_bloc.dart';

@immutable
sealed class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object> get props => [];
}

class FetchExpenseEvent extends ExpenseEvent {
  final int pageKey;
  final bool refresh;

  const FetchExpenseEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class FetchExpenseDetails extends ExpenseEvent {
  final String requestId;

  const FetchExpenseDetails({required this.requestId});

  @override
  List<Object> get props => [requestId];
}

class FetchExpenseType extends ExpenseEvent {
  const FetchExpenseType();

  @override
  List<Object> get props => [];
}

class ExpenseClaimEvent extends ExpenseEvent {
  final ExpenseClaimModel expense;
  const ExpenseClaimEvent(this.expense);
}
