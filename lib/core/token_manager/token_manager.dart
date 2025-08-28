import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';

class TokenManager {
  // Create a single instance of FlutterSecureStorage
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  final Dio dio = Dio();

  // Define the key used to store/retrieve the token
  static const String _accessKey = 'access_token';
  static const String _refreshKey = 'refresh_token';

  // Retrieve the token from secure storage
  Future<String?> get token async => await _storage.read(key: _accessKey);

  // Set the token into secure storage
  Future<void> setToken(String accessToken, refreshToken) async {
    await _storage.write(key: _accessKey, value: accessToken);
    await _storage.write(key: _refreshKey, value: refreshToken);
  }

  // update the access token with refresh token
  Future<void> updateAccessToken() async {
    final refreshToken = await _storage.read(key: _refreshKey);

    if (refreshToken != null) {
      try {
        final response = await dio.post(
          AppEndpoints.baseUrl + AppEndpoints.tokenRefresh,
          data: {'refresh': refreshToken},
        );

        final newAccessToken = response.data['data']['access'];
        final newRefreshToken = response.data['data']['refresh'];

        await _storage.write(key: _accessKey, value: newAccessToken);
        await _storage.write(key: _refreshKey, value: newRefreshToken);
      } on DioException catch (err) {
        await deleteToken();
        router.refresh();
        throw Exception("Invalid refresh token $err");
      }
    } else {
      throw Exception("Authorization Token not found");
    }
  }

  // Delete the token from storage
  Future<void> deleteToken() async {
    await _storage.delete(key: _accessKey);
  }
}
