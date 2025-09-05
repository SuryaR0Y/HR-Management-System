part of 'salary_bloc.dart';

sealed class SalaryEvent extends Equatable {
  const SalaryEvent();

  @override
  List<Object> get props => [];
}

class FetchSalaryListEvent extends SalaryEvent {
  final int pageKey;
  final bool refresh;
  const FetchSalaryListEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}
