import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/salary/data/models/salary_details_model.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';

abstract class SalaryRemoteDatasources {
  Future<List<SalaryDetails>> getSalary(int pageKey);
}

class SalaryRemoteDatasourcesImpl extends SalaryRemoteDatasources {
  final DioClient client;
  final _pageSize = 10;
  SalaryRemoteDatasourcesImpl({required this.client});

  @override
  Future<List<SalaryDetails>> getSalary(int pageKey) async {
    try {
      final response = await client.dio.get(
        AppEndpoints.salaryHistory,
        queryParameters: {"items_per_page": _pageSize, "page": pageKey},
      );
      if (response.statusCode == 200) {
        print('response here - ${response.data['data']['employee_salary_history_data']['salary_details']}');
        final dynamic result = response.data['data']['employee_salary_history_data']['salary_details'];
        return List.from(result.map((item) => SalaryDetailsModel.fromJson(item)));
      } else {
        print('error here');
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      print('error here');
      throw ServerFailure(e.toString());
    }
  }
}
