import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/domain/usecases/holiday_list_usecase.dart';
import 'package:hrmware/features/organization/domain/usecases/terms_condition_usecase.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:meta/meta.dart';

part 'organization_event.dart';
part 'organization_state.dart';

class OrganizationBloc extends Bloc<OrganizationEvent, OrganizationState> {
  final TermsConditionUseCase _termsConditionUseCase;
  final HolidayListUseCase _holidayListUseCase;

  OrganizationBloc(this._termsConditionUseCase, this._holidayListUseCase)
      : super(
          OrganizationState(
            policyState: PagingState(),
            holidayState: PagingState(),
          ),
        ) {
    on<FetchTermsAndConditionEvent>(_onFetchTermsAndConditionEvent);
    on<FetchHolidayEvent>(_onFetchHolidayEvent);
  }

  Future<void> _onFetchTermsAndConditionEvent(
      FetchTermsAndConditionEvent event, Emitter emit) async {
    final currentState = state.policyState;

    if (currentState.isLoading) {
      return;
    }

    emit(state.copyWith(
        policyState: currentState.copyWith(isLoading: true, error: null)));

    try {
      final newKey = (currentState.keys?.last ?? 0) + 1;
      final result = await _termsConditionUseCase.execute(newKey);
      final newItems =
          result.fold((failure) => throw failure, (success) => success);
      final isLastPage = newItems.length < 10;

      emit(state.copyWith(
          policyState: currentState.copyWith(
        pages: [...?currentState.pages, newItems],
        keys: [...?currentState.keys, newKey],
        hasNextPage: !isLastPage,
        isLoading: false,
      )));
    } catch (error) {
      emit(state.copyWith(
          policyState: currentState.copyWith(isLoading: false, error: error)));
    }
  }

  Future<void> _onFetchHolidayEvent(
      FetchHolidayEvent event, Emitter emit) async {
    final currentState = state.holidayState;

    if (currentState.isLoading) {
      return;
    }

    emit(state.copyWith(
        holidayState: currentState.copyWith(isLoading: true, error: null)));

    try {
      final newKey = (currentState.keys?.last ?? 0) + 1;
      final result = await _holidayListUseCase.execute(newKey);
      final newItems =
          result.fold((failure) => throw failure, (success) => success);
      final isLastPage = newItems.length < 10;

      emit(state.copyWith(
          holidayState: currentState.copyWith(
        pages: [...?currentState.pages, newItems],
        keys: [...?currentState.keys, newKey],
        hasNextPage: !isLastPage,
        isLoading: false,
      )));
    } catch (error) {
      emit(state.copyWith(
          holidayState: currentState.copyWith(isLoading: false, error: error)));
    }
  }

  void fetchNextPage() {
    add(FetchTermsAndConditionEvent());
  }

  void fetchNextPageHoliday() {
    add(FetchHolidayEvent());
  }
}
