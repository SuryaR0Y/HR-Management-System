import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/expense/data/models/expense_categories_model.dart';
import 'package:hrmware/features/expense/data/models/expense_claim_model.dart';
import 'package:hrmware/features/expense/data/models/expense_details_model.dart';
import 'package:hrmware/features/expense/data/models/expense_model.dart';

abstract class ExpenseRemoteDatasource {
  Future<List<ExpenseModel>> getExpense(int pageKey);
  Future<ExpenseDetailsModel> getExpenseDetails(String requestId);
  Future<List<ExpenseCategoriesModel>> getExpenseType();
  Future<void> expenseClaim(ExpenseClaimModel expense);
}

class ExpenseRemoteDatasourceImpl implements ExpenseRemoteDatasource {
  final DioClient client;
  final _pageSize = 10;

  ExpenseRemoteDatasourceImpl({required this.client});

  @override
  Future<List<ExpenseModel>> getExpense(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.expenseHistory, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['reimbursement_details'];
        return List.from(result.map((item) => ExpenseModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<ExpenseDetailsModel> getExpenseDetails(String requestId) async {
    try {
      final response = await client.dio.get('${AppEndpoints.expenseDetails}/$requestId');

      if (response.statusCode == 200) {
        final Map<String, dynamic> result = response.data['data']['reimbursement_details'];
        return ExpenseDetailsModel.fromJson(result);
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<ExpenseCategoriesModel>> getExpenseType() async {
    try {
      final response = await client.dio.get(AppEndpoints.expenseClaimDetails);

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['reimbursement_categories'];
        return List.from(result.map((item) => ExpenseCategoriesModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> expenseClaim(ExpenseClaimModel expense) async {
    try {
      final response = await client.dio.post(AppEndpoints.expenseClaim, data: expense.toJson());
      print('data - $expense');
      if (response.statusCode == 201) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    }
  }
}
