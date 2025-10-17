part of 'news_bloc.dart';

sealed class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object> get props => [];
}

class FetchNewsEvent extends NewsEvent {
  final int pageKey;
  final bool refresh;
  const FetchNewsEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class FetchNewsDetails extends NewsEvent {
  final String newsId;

  const FetchNewsDetails({required this.newsId});

  @override
  List<Object> get props => [newsId];
}
