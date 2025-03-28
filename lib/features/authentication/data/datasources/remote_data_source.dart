import 'package:dio/dio.dart';
import 'package:hrmware/features/authentication/data/models/login_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginModel> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<LoginModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        'http://192.168.0.140:8000/api/authentication/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      return LoginModel.fromJson(response.data);
    } on DioException catch (err) {
      throw Exception(err.response?.data['message'] ?? 'Login failed');
    }
  }
}
