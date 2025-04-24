import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/domain/usecases/holiday_list_usecase.dart';

part 'holiday_event.dart';
part 'holiday_state.dart';

class HolidayBloc extends Bloc<HolidayEvent, HolidayState> {
  final HolidayListUseCase _holidayListUseCase;
  HolidayBloc(this._holidayListUseCase) : super(HolidayInitial()) {
    on<FetchHolidayEvent>(_onFetchHolidayEvent);
  }

  Future<void> _onFetchHolidayEvent(
      FetchHolidayEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(HolidayLoading(isRefresh: event.refresh));
      }

      final result = await _holidayListUseCase.execute(event.pageKey);
      final newItems =
          result.fold((failure) => throw failure, (success) => success);

      final isLastPage = newItems.length < 10;

      if (event.pageKey == 1) {
        emit(HolidayLoaded(items: newItems, isLastPage: isLastPage));
      } else {
        final currentState = state;
        if (currentState is HolidayLoaded) {
          emit(HolidayLoaded(
            items: [...currentState.items, ...newItems],
            isLastPage: isLastPage,
          ));
        }
      }
    } catch (e) {
      emit(HolidayError(message: e.toString()));
    }
  }
}
