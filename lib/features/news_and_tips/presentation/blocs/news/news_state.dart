part of 'news_bloc.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object> get props => [];
}

final class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {
  final bool isRefresh;

  const NewsLoading({this.isRefresh = false});

  @override
  List<Object> get props => [isRefresh];
}

class NewsDetailsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<News> items;
  final bool isLastPage;
  final int pageKey;

  const NewsLoaded({
    required this.items,
    required this.isLastPage,
    required this.pageKey,
  });

  @override
  List<Object> get props => [items, isLastPage];
}

class NewsDetailsLoaded extends NewsState {
  final NewsDetails items;

  const NewsDetailsLoaded({
    required this.items,
  });

  @override
  List<Object> get props => [items];
}

class NewsError extends NewsState {
  final String message;

  const NewsError({required this.message});

  @override
  List<Object> get props => [message];
}
