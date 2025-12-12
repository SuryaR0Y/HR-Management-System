part of 'advance_bloc.dart';

@immutable
sealed class AdvanceEvent extends Equatable {
  const AdvanceEvent();

  @override
  List<Object> get props => [];
}

class FetchAdvanceEvent extends AdvanceEvent {
  final int pageKey;
  final bool refresh;

  const FetchAdvanceEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class FetchAdvanceDetails extends AdvanceEvent {
  final String requestId;

  const FetchAdvanceDetails({required this.requestId});

  @override
  List<Object> get props => [requestId];
}

class AdvanceRequestEvent extends AdvanceEvent {
  final AdvanceRequestModel advanceRequest;
  const AdvanceRequestEvent(this.advanceRequest);
}
