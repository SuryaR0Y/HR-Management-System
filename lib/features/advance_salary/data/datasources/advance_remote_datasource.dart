import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_details_model.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_model.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';

abstract class AdvanceRemoteDatasource {
  Future<List<AdvanceModel>> getAdvance(int pageKey);
  Future<AdvanceDetailsModel> getAdvanceDetails(String requestId);
  Future<void> advanceRequest(AdvanceRequestModel advanceRequest);
}

class AdvanceRemoteDatasourceImpl implements AdvanceRemoteDatasource {
  final DioClient client;
  final _pageSize = 10;

  AdvanceRemoteDatasourceImpl({required this.client});

  @override
  Future<List<AdvanceModel>> getAdvance(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.advance, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['advance_requests'];
        return List.from(result.map((item) => AdvanceModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<AdvanceDetailsModel> getAdvanceDetails(String requestId) async {
    try {
      final response = await client.dio.get('${AppEndpoints.advanceDetails}/$requestId');

      if (response.statusCode == 200) {
        final Map<String, dynamic> result = response.data['data']['salary_advance'];
        return AdvanceDetailsModel.fromJson(result);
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
  Future<void> advanceRequest(AdvanceRequestModel advanceRequest) async {
    try {
      final response = await client.dio.post(AppEndpoints.advanceRequest, data: advanceRequest.toJson());
      if (response.statusCode == 201) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (_) {
      rethrow;
    }
  }
}
