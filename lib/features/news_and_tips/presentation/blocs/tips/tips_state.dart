part of 'tips_bloc.dart';

sealed class TipsState extends Equatable {
  const TipsState();

  @override
  List<Object> get props => [];
}

final class TipsInitial extends TipsState {}

class TipsLoading extends TipsState {
  final bool isRefresh;

  const TipsLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class TipsDetailsLoading extends TipsState {}

class TipsLoaded extends TipsState {
  final List<Tips> items;
  final bool isLastPage;
  final int pageKey;

  const TipsLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage];
}

class TipsDetailsLoaded extends TipsState {
  final TipsDetails items;

  const TipsDetailsLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class TipsError extends TipsState {
  final String message;

  const TipsError({required this.message});

  @override
  List<Object> get props => [message];
}
