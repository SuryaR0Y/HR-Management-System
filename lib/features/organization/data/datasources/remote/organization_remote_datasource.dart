import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/data/models/policy_model.dart';

abstract class OrganizationRemoteDatasource {
  Future<PolicyModel> getTermsCondition(int itemNo, int pageNo);
}

class OrganizationRemoteDatasourceImpl implements OrganizationRemoteDatasource {
  final Dio dio;

  OrganizationRemoteDatasourceImpl({required this.dio});

  @override
  Future<PolicyModel> getTermsCondition(int itemNo, int pageNo) async {
    try {
      final response = await dio.get(AppEndpoints.termsconditions,
          queryParameters: {'items_per_page': 10, 'page': 1},
          options: Options(headers: {
            "authorization":
                "Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzQ0MTk2NTgwLCJpYXQiOjE3NDQxMTAxODAsImp0aSI6ImVjODkyYWZhZTBmMDRhYzdhZjZmNDFiYTIyZmNmZTEwIiwidXNlcl9pZCI6MTZ9.3X1hTRAuDoJOxtkRbdPFq_3A3hTPQ5ci-aAWOkUbIYb1kTKGtET6e1X2tD1-d0g4VgygaSB4-HDZ94dr8okw8DCgcG6lOs9MkXb0x4sJiD-TIWMOCZ_BvPg2OF4V5nYArpp23bz3KSRSU5TtOoW0SnH8C6N1TPoC4n8KB4c9OwUkBwvKz6zd0GwJGRD6lrPnyWMhs0WzbecOOxq5FWTdLiS4czpcGQFO8cIGNx04jo_PT4CuOYXASCJBFEEhYzrXg2Wa7PhlBzcdpLAs1Sxoh4VcKYyxvzz_hP-8rmZ34cpi3-9iWrRwiVtSmyW2uv-7cqyIEbCW3lRv1G4ZMxb6rQ",
          }));
      if (response.statusCode == 200) {
        return PolicyModel.fromJson(response.data['data']);
      } else {
        throw ServerFailure(
            response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
