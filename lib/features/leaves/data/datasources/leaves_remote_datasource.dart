import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/data/models/leaves_model.dart';

abstract class LeavesRemoteDatasource {
  Future<List<LeavesModel>> getLeaves(int pageKey);
  Future<void> applyLeaves(ApplyLeavesModel leaves);
}

class LeavesRemoteDatasourceImpl implements LeavesRemoteDatasource {
  final DioClient client;
  final _pageSize = 10;

  LeavesRemoteDatasourceImpl({required this.client});

  @override
  Future<List<LeavesModel>> getLeaves(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.leaveHistory, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['leave'];
        return List.from(result.map((item) => LeavesModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> applyLeaves(ApplyLeavesModel leaves) async {
    try {
      final response = await client.dio.post(AppEndpoints.applyLeave, data: leaves.toJson());
      if (response.statusCode == 201) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
