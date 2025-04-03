class AppEndpoints {
  //SET BASE URL
  static const String _baseUrl = 'http://192.168.0.140:8000/api';

  static String get login => '$_baseUrl/authentication/login';
  static String get forgotPassword =>
      '$_baseUrl/authentication/password/forgot';
}
