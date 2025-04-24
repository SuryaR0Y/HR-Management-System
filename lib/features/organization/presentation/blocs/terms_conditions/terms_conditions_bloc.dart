import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/domain/usecases/terms_condition_usecase.dart';

part 'terms_conditions_event.dart';
part 'terms_conditions_state.dart';

class TermsConditionsBloc
    extends Bloc<TermsConditionsEvent, TermsConditionsState> {
  final TermsConditionUseCase _termsConditionUseCase;
  TermsConditionsBloc(this._termsConditionUseCase)
      : super(TermsConditionsInitial()) {
    on<FetchTermsConditionsEvent>(_onFetchTermsConditionsEvent);
  }

  Future<void> _onFetchTermsConditionsEvent(
      FetchTermsConditionsEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(TermsConditionsLoading(isRefresh: event.refresh));
      }

      final result = await _termsConditionUseCase.execute(event.pageKey);
      final newItems =
          result.fold((failure) => throw failure, (success) => success);

      final isLastPage = newItems.length < 10;

      if (event.pageKey == 1) {
        emit(TermsConditionsLoaded(items: newItems, isLastPage: isLastPage));
      } else {
        final currentState = state;
        if (currentState is TermsConditionsLoaded) {
          emit(TermsConditionsLoaded(
              items: [...currentState.items, ...newItems],
              isLastPage: isLastPage));
        }
      }
    } catch (e) {
      emit(TermsConditionsError(message: e.toString()));
    }
  }
}
