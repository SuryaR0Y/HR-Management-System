import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_categories_usecase.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_details_usecase.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_list_usecase.dart';
import 'package:meta/meta.dart';

part 'expense_event.dart';
part 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final ExpenseListUsecase _expenseListUsecase;
  final ExpenseDetailsUsecase _expenseDetailsUsecase;
  final ExpenseCategoriesUsecase _expenseCategoriesUsecase;

  ExpenseBloc(this._expenseListUsecase, this._expenseDetailsUsecase, this._expenseCategoriesUsecase) : super(ExpenseInitial()) {
    on<FetchExpenseEvent>(_onFetchExpenseEvent);
    on<FetchExpenseDetails>(_onFetchLeaveDetailsEvent);
    on<FetchExpenseType>(_onFetchExpenseType);
  }

  Future<void> _onFetchExpenseEvent(FetchExpenseEvent event, Emitter<ExpenseState> emit) async {
    try {
      if (event.pageKey == 1) {
        emit(ExpenseLoading(isRefresh: event.refresh));
      }

      final result = await _expenseListUsecase.execute(event.pageKey);
      result.fold(
        (failure) => emit(ExpenseError(message: failure.message)),
        (newItems) {
          final isLastPage = newItems.length < 10;
          emit(ExpenseLoaded(items: newItems, isLastPage: isLastPage, pageKey: event.pageKey));
        },
      );
    } catch (e) {
      emit(ExpenseError(message: e.toString()));
    }
  }

  Future<void> _onFetchLeaveDetailsEvent(FetchExpenseDetails event, Emitter emit) async {
    try {
      emit(ExpenseDetailsLoading());
      final result = await _expenseDetailsUsecase.execute(event.requestId);

      result.fold((failure) => emit(ExpenseError(message: failure.message)), (success) {
        emit(ExpenseDetailsLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(ExpenseError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(ExpenseError(message: err.toString()));
    }
  }

  Future<void> _onFetchExpenseType(FetchExpenseType event, Emitter emit) async {
    try {
      emit(ExpenseTypeLoading());
      final result = await _expenseCategoriesUsecase.execute();

      result.fold((failure) => emit(ExpenseError(message: failure.message)), (success) {
        emit(ExpenseTypeLoaded(
          items: success,
        ));
      });
    } on DioException catch (err) {
      emit(ExpenseError(message: err.response?.data['error_message']));
    } catch (err) {
      emit(ExpenseError(message: err.toString()));
    }
  }
}
