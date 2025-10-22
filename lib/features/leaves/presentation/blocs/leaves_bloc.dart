import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_details.dart';
import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:hrmware/features/leaves/domain/usecases/apply_leaves_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leave_details_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leave_type_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leaves_list_usecase.dart';
import 'package:meta/meta.dart';

part 'leaves_event.dart';
part 'leaves_state.dart';

class LeavesBloc extends Bloc<LeavesEvent, LeavesState> {
  final LeavesListUsecase _leavesListUsecase;
  final ApplyLeavesUsecase _applyLeavesUsecase;
  final LeaveDetailsUsecase _leaveDetailsUsecase;
  final LeaveTypeUsecase _leaveTypeUsecase;

  LeavesBloc(this._leavesListUsecase, this._applyLeavesUsecase, this._leaveDetailsUsecase, this._leaveTypeUsecase) : super(LeavesInitial()) {
    on<FetchLeavesEvent>(_onFetchLeavesEvent);
    on<ApplyLeavesEvent>(_applyLeavesEvent);
    on<FetchLeaveDetails>(_onFetchLeaveDetailsEvent);
    on<FetchLeavesType>(_onFetchLeavesType);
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

  Future<void> _onFetchLeaveDetailsEvent(FetchLeaveDetails event, Emitter emit) async {
    try {
      emit(LeavesDetailsLoading());
      final result = await _leaveDetailsUsecase.execute(event.leaveApplicationId);

      result.fold((failure) => emit(LeavesError(message: failure.message)), (success) {
        emit(LeavesDetailsLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(LeavesError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(LeavesError(message: err.toString()));
    }
  }

  Future<void> _onFetchLeavesType(FetchLeavesType event, Emitter emit) async {
    try {
      emit(LeavesTypeLoading());
      final result = await _leaveTypeUsecase.execute();

      result.fold((failure) => emit(LeavesError(message: failure.message)), (success) {
        emit(LeavesTypeLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(LeavesError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(LeavesError(message: err.toString()));
    }
  }
}
