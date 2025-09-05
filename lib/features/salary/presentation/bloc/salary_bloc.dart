import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/domain/usecases/salary_details_usecase.dart';

part 'salary_event.dart';
part 'salary_state.dart';

class SalaryBloc extends Bloc<SalaryEvent, SalaryState> {
  final SalaryDetailsUsecase _salaryDetailsUsecase;

  SalaryBloc(this._salaryDetailsUsecase) : super(SalaryInitial()) {
    on<FetchSalaryListEvent>(_onFetchSalaryListEvent);
  }

  Future<void> _onFetchSalaryListEvent(FetchSalaryListEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(SalaryLoading(isRefresh: event.refresh));
      }
      final result = await _salaryDetailsUsecase.execute(event.pageKey);
      final items = result.fold((failure) => throw failure, (success) => success);

      final isLastPage = items.length < 5;

      if (event.pageKey == 1) {
        emit(SalaryLoaded(items: items, isLastPage: isLastPage));
      } else {
        final currentState = state as SalaryLoaded;
        emit(SalaryLoaded(items: [...currentState.items, ...items], isLastPage: isLastPage));
      }
    } catch (error) {
      emit(SalaryError(error.toString()));
    }
  }
}
