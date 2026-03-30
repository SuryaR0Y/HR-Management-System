class AppEndpoints {
  //SET BASE URL
  // static const String baseUrl = 'https://service-connect.hrmware.com/api/';
  static const String baseUrl = 'http://192.168.0.163:8000/api/';

  //Auth
  static String get login => 'authentication/login';
  static String get logout => 'authentication/logout';
  static String get forgotPassword => 'authentication/password/forgot';
  static String get tokenRefresh => 'authentication/token/refresh/';
  static String get changePassword => 'authentication/password/change';

  //Organization
  static String get termsconditions => 'organization/terms-conditions';
  static String get holidayList => 'dashboard/holidays/list';

  //Attendance
  static String get attendance => 'attendance/save';
  static String get getAttendance => 'attendance/get';
  static String get getAllUser => 'attendance/all-users';
  static String get saveEodTask => 'attendance/task/create';
  static String get taskList => 'attendance/task/list';
  static String get deleteTask => 'attendance/task/delete';
  static String get timeSheet => 'attendance/timesheet';
  static String get location => 'employee/location';

  //Dashboard
  static String get news => 'announcements/news';
  static String get tips => 'announcements/tips';
  static String get notification => 'notification/dashboard-notifications';
  static String get notificationCount => 'notification/show-notification-count';
  static String get markAllRead => 'notification/read-all-true';
  static String get userInfo => 'employee/get-personal-information';
  static String get hrSupport => 'dashboard/request/help';
  static String get profileDetails => 'employee/profile';
  static String get editProfile => 'employee/profile';
  static String get documents => 'employee/document-informations';

  //Leave
  static String get leaveHistory => 'leaves/my-leave-history';
  static String get applyLeave => 'leaves/apply';
  static String get leaveDetails => 'leaves/application-details';

  //Salary
  static String get salaryHistory => 'salary/history';
  static String get salary => 'salary/';
  static String get paySlip => 'salary/pay-slip/';

  //Expense
  static String get expenseHistory => 'salary/reimbursement/list';
  static String get expenseDetails => 'salary/reimbursement/details';
  static String get expenseClaimDetails => 'salary/reimbursement/create';
  static String get expenseClaim => 'salary/reimbursement/create';

  //Advance
  static String get advance => 'salary/advances';
  static String get advanceDetails => 'salary/advances';
  static String get advanceRequest => 'salary/advances';
}
