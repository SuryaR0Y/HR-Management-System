part of 'organization_bloc.dart';

// organization_state.dart
@immutable
class OrganizationState extends Equatable {
  final PagingState<int, Policy> policyState;
  final PagingState<int, Holiday> holidayState;
  const OrganizationState({
    required this.policyState,
    required this.holidayState,
  });

  OrganizationState copyWith({
    PagingState<int, Policy>? policyState,
    PagingState<int, Holiday>? holidayState,
  }) {
    return OrganizationState(
      policyState: policyState ?? this.policyState,
      holidayState: holidayState ?? this.holidayState,
    );
  }

  @override
  List<Object> get props => [policyState, holidayState];
}
