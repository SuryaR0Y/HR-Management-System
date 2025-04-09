class AppEndpoints {
  //SET BASE URL
  static const String baseUrl = 'http://192.168.0.130:8000/api/';
  static String get login => 'authentication/login';
  static String get forgotPassword => 'authentication/password/forgot';
  static String get termsconditions => 'organization/terms-conditions';
}


// {
//   "email": "mailto:anand@vyrazu.com",
//   "password": "DjangoAdmin123"
// }