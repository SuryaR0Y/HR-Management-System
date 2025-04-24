part of 'terms_conditions_bloc.dart';

sealed class TermsConditionsEvent extends Equatable {
  const TermsConditionsEvent();

  @override
  List<Object> get props => [];
}

class FetchTermsConditionsEvent extends TermsConditionsEvent {
  final int pageKey;
  final bool refresh;

  const FetchTermsConditionsEvent(
      {required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}
