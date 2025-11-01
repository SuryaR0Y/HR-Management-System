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

class SalaryDetailsLoading extends SalaryState {}

class SalaryLoaded extends SalaryState {
  final List<SalaryDetails> items;
  final bool isLastPage;
  final int pageKey;
  const SalaryLoaded({required this.isLastPage, required this.items, required this.pageKey});
  @override
  List<Object> get props => [items, isLastPage, pageKey];
}

class SalaryDetailsLoaded extends SalaryState {
  final List<SalaryComponents> items;

  const SalaryDetailsLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class DownloadPaySlipLoading extends SalaryState {}

class DownloadPaySlipSuccess extends SalaryState {}

class SalaryError extends SalaryState {
  final String message;
  const SalaryError(this.message);
}

class MarkAllReadLoaded extends SalaryState {
  final String? message;
  const MarkAllReadLoaded(this.message);
}
