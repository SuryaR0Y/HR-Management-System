import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/authentication/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password, String deviceToken);
  Future<Unit> forgotPassword(String email);
  Future<void> logout(String deviceToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient client;
  final TokenManager tokenManager;

  AuthRemoteDataSourceImpl({required this.client, required this.tokenManager});

  @override
  Future<UserModel> login(String email, String password, String deviceToken) async {
    try {
      final response = await client.dio.post(AppEndpoints.login, data: {'email': email, 'password': password, 'device_token': deviceToken});

      tokenManager.setToken(response.data['data']['access'], response.data['data']['refresh'], deviceToken);
      return UserModel.fromJson(response.data['data']);
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<Unit> forgotPassword(String email) async {
    try {
      final response = await client.dio.post(AppEndpoints.forgotPassword, data: {'email': email});

      if (response.statusCode == 200) {
        return unit;
      } else {
        throw const ServerFailure(StringConstants.passwordResetFailed);
      }
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> logout(String deviceToken) async {
    try {
      final response = await client.dio.post(AppEndpoints.logout, data: {'device_token': deviceToken});

      if (response.statusCode == 200) {
        tokenManager.deleteAllToken();
        router.refresh();
      } else {
        throw const ServerFailure(StringConstants.somethingWentWrong);
      }
    } on DioException catch (_) {
      rethrow;
    }
  }
}
