import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/app_endpoints.dart';
import 'package:hrmware/features/authentication/data/models/login_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        AppEndpoints.login,
        data: {'email': email, 'password': password},
      );
      return UserModel.fromJson(response.data['data']);
    } on DioException catch (err) {
      throw Exception(err.response?.data['message'] ?? 'Login failed');
    }
  }
}
