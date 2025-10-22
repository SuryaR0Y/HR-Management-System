import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/data/models/leave_details_model.dart';
import 'package:hrmware/features/leaves/data/models/leave_type_model.dart';
import 'package:hrmware/features/leaves/data/models/leaves_model.dart';

abstract class LeavesRemoteDatasource {
  Future<List<LeavesModel>> getLeaves(int pageKey);
  Future<void> applyLeaves(ApplyLeavesModel leaves);
  Future<LeaveDetailsModel> getLeaveDetails(String leaveApplicationID);
  Future<List<LeaveTypeModel>> getLeaveType();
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
      throw ServerFailure(e.response?.data['error_message']);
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
      throw ServerFailure(e.response?.data['error_message']);
    }
  }

  @override
  Future<LeaveDetailsModel> getLeaveDetails(String leaveApplicationID) async {
    try {
      final response = await client.dio.get(AppEndpoints.leaveDetails, queryParameters: {'leave_application_id': leaveApplicationID});

      if (response.statusCode == 200) {
        final Map<String, dynamic> result = response.data['data']['leave'];
        return LeaveDetailsModel.fromJson(result);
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
  Future<List<LeaveTypeModel>> getLeaveType() async {
    try {
      final response = await client.dio.get(AppEndpoints.applyLeave);

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data'];
        return List.from(result.map((item) => LeaveTypeModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
