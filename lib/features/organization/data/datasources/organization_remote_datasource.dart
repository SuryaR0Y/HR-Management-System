import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/organization/data/models/holiday_model.dart';
import 'package:hrmware/features/organization/data/models/policy_model.dart';

abstract class OrganizationRemoteDatasource {
  Future<List<PolicyModel>> getTermsCondition(int itemNo, int pageNo);
  Future<List<HolidayModel>> getHolidayList(int itemNo, int pageNo);
}

class OrganizationRemoteDatasourceImpl implements OrganizationRemoteDatasource {
  final DioClient client;

  OrganizationRemoteDatasourceImpl({required this.client});

  @override
  Future<List<PolicyModel>> getTermsCondition(int itemNo, int pageNo) async {
    try {
      final response = await client.dio.get(AppEndpoints.termsconditions,
          queryParameters: {'items_per_page': 10, 'page': 1});

      if (response.statusCode == 200) {
        final List<dynamic> result =
            response.data['data']['terms_conditions_data'];
        return result.map((item) => PolicyModel.fromJson(item)).toList();
      } else {
        throw ServerFailure(
            response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<HolidayModel>> getHolidayList(int itemNo, int pageNo) async {
    try {
      final response = await client.dio.get(AppEndpoints.holidayList,
          queryParameters: {'items_per_page': 10, 'page': 1});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['holidays'];
        return result.map((item) => HolidayModel.fromJson(item)).toList();
      } else {
        throw ServerFailure(
            response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
