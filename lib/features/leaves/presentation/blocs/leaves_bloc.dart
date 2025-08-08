import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/domain/usecases/apply_leaves_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leaves_list_usecase.dart';
import 'package:meta/meta.dart';

part 'leaves_event.dart';
part 'leaves_state.dart';

class LeavesBloc extends Bloc<LeavesEvent, LeavesState> {
  final LeavesListUsecase _leavesListUsecase;
  final ApplyLeavesUsecase _applyLeavesUsecase;

  LeavesBloc(this._leavesListUsecase, this._applyLeavesUsecase) : super(LeavesInitial()) {
    on<FetchLeavesEvent>(_onFetchLeavesEvent);
    on<ApplyLeavesEvent>(_applyLeavesEvent);
  }

  Future<void> _onFetchLeavesEvent(FetchLeavesEvent event, Emitter emit) async {
    try {
      if (event.pageKey == 1) {
        emit(LeavesLoading(isRefresh: event.refresh));
      }

      final result = await _leavesListUsecase.execute(event.pageKey);
      final newItems = result.fold((failure) => throw failure, (success) => success);

      final isLastPage = newItems.length < 10;

      if (event.pageKey == 1) {
        emit(LeavesLoaded(items: newItems, isLastPage: isLastPage));
      } else {
        final currentState = state;
        if (currentState is LeavesLoaded) {
          emit(LeavesLoaded(
            items: [...currentState.items, ...newItems],
            isLastPage: isLastPage,
          ));
        }
      }
    } catch (e) {
      emit(LeavesError(message: e.toString()));
    }
  }

  Future<void> _applyLeavesEvent(ApplyLeavesEvent event, Emitter<LeavesState> emit) async {
    emit(ApplyLeavesLoading());
    final result = await _applyLeavesUsecase.execute(event.leaves);
    result.fold(
      (failure) => emit(LeavesError(message: failure.message)),
      (success) {
        emit(ApplyLeavesSuccess());
      },
    );
  }
}
