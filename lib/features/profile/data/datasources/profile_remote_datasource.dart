import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';

abstract class ProfileRemoteDatasource {
  Future<Unit> changePassword(String currentPassword, newPassword, confirmPassword);
  Future<Unit> getHrSupport();
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final DioClient client;
  final TokenManager tokenManager;

  ProfileRemoteDatasourceImpl({required this.client, required this.tokenManager});

  @override
  Future<Unit> changePassword(String currentPassword, newPassword, confirmPassword) async {
    try {
      final response = await client.dio.put(
        AppEndpoints.changePassword,
        data: {'current_password': currentPassword, 'new_password': newPassword, 'confirm_password': confirmPassword},
      );

      if (response.statusCode == 200) {
        return unit;
      } else {
        throw const ServerFailure(StringConstants.passwordResetFailed);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<Unit> getHrSupport() async {
    try {
      final response = await client.dio.post(
        AppEndpoints.hrSupport,
      );

      if (response.statusCode == 200) {
        return unit;
      } else {
        throw const ServerFailure(StringConstants.hrSupportRequestFailed);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
