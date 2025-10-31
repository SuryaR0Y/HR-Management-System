part of 'terms_conditions_bloc.dart';

sealed class TermsConditionsState extends Equatable {
  const TermsConditionsState();

  @override
  List<Object> get props => [];
}

final class TermsConditionsInitial extends TermsConditionsState {}

class TermsConditionsLoading extends TermsConditionsState {
  final bool isRefresh;

  const TermsConditionsLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class TermsConditionsLoaded extends TermsConditionsState {
  final List<Policy> items;
  final bool isLastPage;
  final int pageKey;

  const TermsConditionsLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage];
}

class TermsConditionsError extends TermsConditionsState {
  final String message;

  const TermsConditionsError({required this.message});

  @override
  List<Object> get props => [message];
}
