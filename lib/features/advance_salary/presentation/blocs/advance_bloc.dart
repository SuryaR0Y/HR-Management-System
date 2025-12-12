import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance_details.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_details_usecase.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_list_usecase.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_request_usecase.dart';
import 'package:meta/meta.dart';

part 'advance_event.dart';
part 'advance_state.dart';

class AdvanceBloc extends Bloc<AdvanceEvent, AdvanceState> {
  final AdvanceListUsecase _advanceListUsecase;
  final AdvanceDetailsUsecase _advanceDetailsUsecase;
  final AdvanceRequestUsecase _advanceRequestUsecase;

  AdvanceBloc(this._advanceListUsecase, this._advanceDetailsUsecase, this._advanceRequestUsecase) : super(AdvanceInitial()) {
    on<FetchAdvanceEvent>(_onFetchAdvanceEvent);
    on<FetchAdvanceDetails>(_onFetchAdvanceDetailsEvent);
    on<AdvanceRequestEvent>(_onAdvanceRequestEvent);
  }

  Future<void> _onFetchAdvanceEvent(FetchAdvanceEvent event, Emitter<AdvanceState> emit) async {
    try {
      if (event.pageKey == 1) {
        emit(AdvanceLoading(isRefresh: event.refresh));
      }

      final result = await _advanceListUsecase.execute(event.pageKey);
      result.fold((failure) => emit(AdvanceError(message: failure.message)), (newItems) {
        final isLastPage = newItems.length < 10;
        emit(AdvanceLoaded(items: newItems, isLastPage: isLastPage, pageKey: event.pageKey));
      });
    } on DioException catch (err) {
      emit(AdvanceError(message: err.response?.data['error_message']));
    } catch (e) {
      emit(AdvanceError(message: e.toString()));
    }
  }

  Future<void> _onFetchAdvanceDetailsEvent(FetchAdvanceDetails event, Emitter emit) async {
    try {
      emit(AdvanceDetailsLoading());
      final result = await _advanceDetailsUsecase.execute(event.requestId);

      result.fold((failure) => emit(AdvanceError(message: failure.message)), (success) {
        emit(AdvanceDetailsLoaded(items: success));
      });
    } on DioException catch (err) {
      emit(AdvanceError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(AdvanceError(message: err.toString()));
    }
  }

  Future<void> _onAdvanceRequestEvent(AdvanceRequestEvent event, Emitter<AdvanceState> emit) async {
    emit(AdvanceRequestLoading());
    final result = await _advanceRequestUsecase.execute(event.advanceRequest);
    result.fold((failure) => emit(AdvanceError(message: failure.message)), (success) {
      emit(AdvanceRequestSuccess());
    });
  }
}
