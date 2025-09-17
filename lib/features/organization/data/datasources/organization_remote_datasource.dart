import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/organization/data/models/holiday_model.dart';
import 'package:hrmware/features/organization/data/models/policy_model.dart';

abstract class OrganizationRemoteDatasource {
  Future<List<PolicyModel>> getTermsCondition(int pageKey);
  Future<List<HolidayModel>> getHolidayList(int pageKey, int year);
}

class OrganizationRemoteDatasourceImpl implements OrganizationRemoteDatasource {
  final DioClient client;
  final _pageSize = 10;

  OrganizationRemoteDatasourceImpl({required this.client});

  @override
  Future<List<PolicyModel>> getTermsCondition(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.termsconditions, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['terms_conditions_data'];
        return List.from(result.map((item) => PolicyModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<HolidayModel>> getHolidayList(int pageKey, int year) async {
    try {
      final response = await client.dio.get(AppEndpoints.holidayList, queryParameters: {
        'items_per_page': _pageSize,
        'page': pageKey,
        'year': year,
      });

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['holidays'];
        return List.from(result.map((item) => HolidayModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
