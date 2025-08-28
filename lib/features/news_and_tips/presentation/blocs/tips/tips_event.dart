part of 'tips_bloc.dart';

sealed class TipsEvent extends Equatable {
  const TipsEvent();

  @override
  List<Object> get props => [];
}

class FetchTipsEvent extends TipsEvent {
  final int pageKey;
  final bool refresh;
  const FetchTipsEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}
