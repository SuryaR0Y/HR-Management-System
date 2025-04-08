import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/authentication/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<Unit> forgotPassword(String email);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        AppEndpoints.login,
        data: {'email': email, 'password': password},
      );
      if (response.statusCode == 200) {
        print(response.data['data']['access']);
        return UserModel.fromJson(response.data['data']);
      } else {
        throw const ServerFailure(StringConstants.loginFailed);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<Unit> forgotPassword(String email) async {
    try {
      final response = await dio.post(
        AppEndpoints.forgotPassword,
        data: {'email': email},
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
}
