import 'package:go_router/go_router.dart';
import 'package:hrmware/features/attendance/view/screens/attendance_screen.dart';
import 'package:hrmware/features/auth/screens/login_screen.dart';
import 'package:hrmware/features/dashboard/screens/dashboard_screen.dart';
import 'package:hrmware/features/organization/view/screens/organization_screen.dart';
import 'package:hrmware/features/root/screens/root_screen.dart';
import 'package:hrmware/features/profile/screens/profile_screen.dart';
import 'package:hrmware/features/salary/screens/salary_screen.dart';

class AppRoute {
  static const root = '/';
  static const profileScreen = '/profile';
  static const loginScreen='/login';
}

const bottomBarRouter = [
  DashboardScreen(),
  OrganizationScreen(),
  AttendanceScreen(),
  SalaryScreen()
];

final router = GoRouter(initialLocation: AppRoute.root, routes: [
  GoRoute(
    path: AppRoute.root,
    builder: (context, state) =>  LoginScreen(),
  ),
  GoRoute(
    path: AppRoute.profileScreen,
    builder: (context, state) => const ProfileScreen(),
  ),
  GoRoute(
    path: AppRoute.loginScreen,
    builder: (context, state) => const RootScreen(),
  ),
]);
