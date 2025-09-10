import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/domain/usecases/download_payslip_usecase.dart';
import 'package:hrmware/features/salary/domain/usecases/salary_components_usecase.dart';
import 'package:hrmware/features/salary/domain/usecases/salary_details_usecase.dart';

part 'salary_event.dart';
part 'salary_state.dart';

class SalaryBloc extends Bloc<SalaryEvent, SalaryState> {
  final SalaryDetailsUsecase _salaryDetailsUsecase;
  final SalaryComponentsUsecase _salaryComponentsUsecase;
  final DownloadPayslipUsecase _downloadPayslipUsecase;

  SalaryBloc(this._salaryDetailsUsecase, this._salaryComponentsUsecase, this._downloadPayslipUsecase) : super(SalaryInitial()) {
    on<FetchSalaryListEvent>(_onFetchSalaryListEvent);
    on<FetchSalaryDetails>(_onFetchSalaryComponentsEvent);
    on<DownloadPaySlipEvent>(_onDownloadPaySlipEvent);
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

  Future<void> _onFetchSalaryComponentsEvent(FetchSalaryDetails event, Emitter emit) async {
    try {
      emit(SalaryDetailsLoading());
      final result = await _salaryComponentsUsecase.execute(event.salaryDetailsId);

      result.fold((failure) => emit(SalaryError(failure.message)), (success) {
        emit(SalaryDetailsLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(SalaryError(err.response?.data['error_message']));
    } catch (err) {
      emit(SalaryError(err.toString()));
    }
  }

  Future<void> _onDownloadPaySlipEvent(DownloadPaySlipEvent event, Emitter<SalaryState> emit) async {
    emit(DownloadPaySlipLoading());
    final result = await _downloadPayslipUsecase.execute(event.salaryDetailsId, event.fileResponseType, event.response);
    result.fold(
      (failure) => emit(SalaryError(failure.message)),
      (success) {
        emit(DownloadPaySlipSuccess());
      },
    );
  }
}
