import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/tips_list_usecase.dart';

import '../../../domain/entities/tips.dart';

part 'tips_event.dart';
part 'tips_state.dart';

class TipsBloc extends Bloc<TipsEvent, TipsState> {
  final TipsListUsecase _tipsListUseCase;
  TipsBloc(this._tipsListUseCase) : super(TipsInitial()) {
    on<FetchTipsEvent>(_onFetchTipsEvent);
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
}
