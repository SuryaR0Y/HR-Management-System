import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips_details.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/tips_details_usecase.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/tips_list_usecase.dart';

import '../../../domain/entities/tips.dart';

part 'tips_event.dart';
part 'tips_state.dart';

class TipsBloc extends Bloc<TipsEvent, TipsState> {
  final TipsListUsecase _tipsListUseCase;
  final TipsDetailsUsecase _tipsDetailsUsecase;
  TipsBloc(this._tipsListUseCase, this._tipsDetailsUsecase) : super(TipsInitial()) {
    on<FetchTipsEvent>(_onFetchTipsEvent);
    on<FetchTipsDetails>(_onFetchTipsDetails);
  }

  Future<void> _onFetchTipsEvent(FetchTipsEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(TipsLoading(isRefresh: event.refresh));
      }

      final result = await _tipsListUseCase.execute(event.pageKey);
      final newItems = result.fold((failure) => throw failure, (success) => success);

      final isLastPage = newItems.length < 10;

      if (event.pageKey == 1) {
        emit(TipsLoaded(items: newItems, isLastPage: isLastPage));
      } else {
        final currentState = state;
        if (currentState is TipsLoaded) {
          emit(TipsLoaded(
            items: [...currentState.items, ...newItems],
            isLastPage: isLastPage,
          ));
        }
      }
    } catch (e) {
      emit(TipsError(message: e.toString()));
    }
  }

  Future<void> _onFetchTipsDetails(FetchTipsDetails event, Emitter emit) async {
    try {
      emit(TipsDetailsLoading());
      final result = await _tipsDetailsUsecase.execute(event.tipsId);

      result.fold((failure) => emit(TipsError(message: failure.message)), (success) {
        emit(TipsDetailsLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(TipsError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(TipsError(message: err.toString()));
    }
  }
}
