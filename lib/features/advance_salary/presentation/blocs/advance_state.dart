part of 'advance_bloc.dart';

@immutable
sealed class AdvanceState extends Equatable {
  const AdvanceState();
  @override
  List<Object> get props => [];
}

final class AdvanceInitial extends AdvanceState {}

class AdvanceLoading extends AdvanceState {
  final bool isRefresh;

  const AdvanceLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class AdvanceDetailsLoading extends AdvanceState {}

class AdvanceRequestLoading extends AdvanceState {}

class AdvanceRequestSuccess extends AdvanceState {}

class AdvanceLoaded extends AdvanceState {
  final List<Advance> items;
  final bool isLastPage;
  final int pageKey;

  const AdvanceLoaded({required this.items, required this.isLastPage, required this.pageKey});

  @override
  List<Object> get props => [items, isLastPage, pageKey];
}

class AdvanceDetailsLoaded extends AdvanceState {
  final AdvanceDetails items;

  const AdvanceDetailsLoaded({required this.items});

  @override
  List<Object> get props => [items];
}

class AdvanceError extends AdvanceState {
  final String message;

  const AdvanceError({required this.message});

  @override
  List<Object> get props => [message];
}
