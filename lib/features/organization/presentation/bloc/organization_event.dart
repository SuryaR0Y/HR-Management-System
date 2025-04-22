part of 'organization_bloc.dart';

@immutable
sealed class OrganizationEvent extends Equatable {}

class FetchTermsAndConditionEvent extends OrganizationEvent {
  FetchTermsAndConditionEvent();

  @override
  List<Object?> get props => [];
}

class FetchHolidayEvent extends OrganizationEvent {
  FetchHolidayEvent();

  @override
  List<Object?> get props => [];
}
