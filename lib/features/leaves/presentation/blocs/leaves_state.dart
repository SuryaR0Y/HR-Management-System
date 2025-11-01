part of 'leaves_bloc.dart';

@immutable
sealed class LeavesState extends Equatable {
  const LeavesState();
  @override
  List<Object> get props => [];
}

final class LeavesInitial extends LeavesState {}

class LeavesLoading extends LeavesState {
  final bool isRefresh;

  const LeavesLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class ApplyLeavesLoading extends LeavesState {}

class ApplyLeavesSuccess extends LeavesState {}

class LeavesDetailsLoading extends LeavesState {}

class LeavesTypeLoading extends LeavesState {}

class LeavesLoaded extends LeavesState {
  final List<Leaves> items;
  final bool isLastPage;
  final int pageKey;

  const LeavesLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage, pageKey];
}

class LeavesTypeLoaded extends LeavesState {
  final List<LeaveType> items;

  const LeavesTypeLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class LeavesDetailsLoaded extends LeavesState {
  final LeaveDetails items;

  const LeavesDetailsLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class LeavesError extends LeavesState {
  final String message;

  const LeavesError({required this.message});

  @override
  List<Object> get props => [message];
}
