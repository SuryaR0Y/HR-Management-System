part of 'organization_bloc.dart';

@immutable
sealed class OrganizationEvent extends Equatable {}

class TermsAndConditionEvent extends OrganizationEvent {
  final int itemNo;
  final int pageNo;
  TermsAndConditionEvent(this.itemNo, this.pageNo);

  @override
  List<Object?> get props => [itemNo, pageNo];
}
