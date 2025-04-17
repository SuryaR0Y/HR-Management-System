import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenManager {
  // Create a single instance of FlutterSecureStorage
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Define the key used to store/retrieve the token
  static const String _key = 'access_token';

  // Retrieve the token from secure storage
  Future<String?> get token async => await _storage.read(key: _key);

  // Set the token into secure storage
  Future<void> setToken(String token) async {
    await _storage.write(key: _key, value: token);
  }

  // Delete the token from storage
  Future<void> deleteToken() async {
    await _storage.delete(key: _key);
  }
}
