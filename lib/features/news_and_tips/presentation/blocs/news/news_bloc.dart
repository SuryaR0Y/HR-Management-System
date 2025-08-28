import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/news_list_usecase.dart';

import '../../../domain/entities/news.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsListUsecase _newsListUseCase;
  NewsBloc(this._newsListUseCase) : super(NewsInitial()) {
    on<FetchNewsEvent>(_onFetchNewsEvent);
  }

  Future<void> _onFetchNewsEvent(FetchNewsEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(NewsLoading(isRefresh: event.refresh));
      }

      final result = await _newsListUseCase.execute(event.pageKey);
      final newItems = result.fold((failure) => throw failure, (success) => success);

      final isLastPage = newItems.length < 10;

      if (event.pageKey == 1) {
        emit(NewsLoaded(items: newItems, isLastPage: isLastPage));
      } else {
        final currentState = state;
        if (currentState is NewsLoaded) {
          emit(NewsLoaded(
            items: [...currentState.items, ...newItems],
            isLastPage: isLastPage,
          ));
        }
      }
    } catch (e) {
      emit(NewsError(message: e.toString()));
    }
  }
}
