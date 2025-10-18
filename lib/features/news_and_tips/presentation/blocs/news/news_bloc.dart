import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news_details.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/news_details_usecase.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/news_list_usecase.dart';

import '../../../domain/entities/news.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsListUsecase _newsListUseCase;
  final NewsDetailsUsecase _newsDetailsUsecase;
  NewsBloc(this._newsListUseCase, this._newsDetailsUsecase) : super(NewsInitial()) {
    on<FetchNewsEvent>(_onFetchNewsEvent);
    on<FetchNewsDetails>(_onFetchNewsDetails);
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

  Future<void> _onFetchNewsDetails(FetchNewsDetails event, Emitter emit) async {
    try {
      emit(NewsDetailsLoading());
      final result = await _newsDetailsUsecase.execute(event.newsId);

      result.fold((failure) => emit(NewsError(message: failure.message)), (success) {
        emit(NewsDetailsLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(NewsError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(NewsError(message: err.toString()));
    }
  }
}
