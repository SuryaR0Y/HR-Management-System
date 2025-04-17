class AppEndpoints {
  //SET BASE URL
  static const String baseUrl = 'http://192.168.0.130:8000/api/';
  //Auth
  static String get login => 'authentication/login';
  static String get forgotPassword => 'authentication/password/forgot';

  //Organization
  static String get termsconditions => 'organization/terms-conditions';
  static String get holidayList => 'dashboard/holidays/list';

  //Attendance
  static String get attendance => 'attendance/save';
  static String get getAttendance => 'attendance/get';

  //Dashboard
  static String get news => 'announcements/news';
  static String get tips => 'announcements/tips';
}


// {
//   "email": "mailto:anand@vyrazu.com",
//   "password": "DjangoAdmin123"
// }