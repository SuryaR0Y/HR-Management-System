part of 'salary_bloc.dart';

sealed class SalaryState extends Equatable {
  const SalaryState();

  @override
  List<Object> get props => [];
}

class SalaryInitial extends SalaryState {}

class SalaryLoading extends SalaryState {
  final bool isRefresh;
  const SalaryLoading({this.isRefresh = false});
  @override
  List<Object> get props => [isRefresh];
}

class SalaryLoaded extends SalaryState {
  final List<SalaryDetails> items;
  final bool isLastPage;
  const SalaryLoaded({required this.isLastPage, required this.items});
  @override
  List<Object> get props => [items, isLastPage];
}

class SalaryError extends SalaryState {
  final String message;
  const SalaryError(this.message);
}

class MarkAllReadLoaded extends SalaryState {
  final String? message;
  const MarkAllReadLoaded(this.message);
}
