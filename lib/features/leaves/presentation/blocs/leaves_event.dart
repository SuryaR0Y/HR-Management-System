part of 'leaves_bloc.dart';

@immutable
sealed class LeavesEvent extends Equatable {
  const LeavesEvent();

  @override
  List<Object> get props => [];
}

class FetchLeavesEvent extends LeavesEvent {
  final int pageKey;
  final bool refresh;

  const FetchLeavesEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class FetchLeavesType extends LeavesEvent {
  const FetchLeavesType();

  @override
  List<Object> get props => [];
}

class FetchLeaveDetails extends LeavesEvent {
  final String leaveApplicationId;

  const FetchLeaveDetails({required this.leaveApplicationId});

  @override
  List<Object> get props => [leaveApplicationId];
}

class ApplyLeavesEvent extends LeavesEvent {
  final ApplyLeavesModel leaves;
  const ApplyLeavesEvent(this.leaves);
}
