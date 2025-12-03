part of 'expense_bloc.dart';

@immutable
sealed class ExpenseState extends Equatable {
  const ExpenseState();
  @override
  List<Object> get props => [];
}

final class ExpenseInitial extends ExpenseState {}

class ExpenseTypeLoading extends ExpenseState {}

class ExpenseLoading extends ExpenseState {
  final bool isRefresh;

  const ExpenseLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class ExpenseDetailsLoading extends ExpenseState {}

class ExpenseClaimLoading extends ExpenseState {}

class ExpenseClaimSuccess extends ExpenseState {}

class ExpenseLoaded extends ExpenseState {
  final List<Expense> items;
  final bool isLastPage;
  final int pageKey;

  const ExpenseLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage, pageKey];
}

class ExpenseDetailsLoaded extends ExpenseState {
  final ExpenseDetails items;

  const ExpenseDetailsLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class ExpenseTypeLoaded extends ExpenseState {
  final List<ExpenseCategories> items;

  const ExpenseTypeLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError({required this.message});

  @override
  List<Object> get props => [message];
}
