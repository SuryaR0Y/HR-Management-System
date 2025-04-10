part of 'organization_bloc.dart';

@immutable
sealed class OrganizationState extends Equatable {
  const OrganizationState();

  @override
  List<Object> get props => [];
}

class OrganizationInitial extends OrganizationState {}

class OrganizationLoading extends OrganizationState {}

class OrganizationError extends OrganizationState {
  final String message;
  const OrganizationError(this.message);
  @override
  List<Object> get props => [message];
}

class TermsAndConditionSuccess extends OrganizationState {
  final List<Policy> policy;
  const TermsAndConditionSuccess(this.policy);
}
