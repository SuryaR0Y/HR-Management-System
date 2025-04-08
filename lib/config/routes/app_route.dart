import 'package:go_router/go_router.dart';
import 'package:hrmware/features/attendance/presentation/page/attendance_pages.dart';
import 'package:hrmware/features/authentication/presentation/pages/login_screen.dart';
import 'package:hrmware/features/dashboard/screens/dashboard_screen.dart';
import 'package:hrmware/features/organization/presentation/screens/organization_screen.dart';
import 'package:hrmware/features/root/screens/root_screen.dart';
import 'package:hrmware/features/profile/screens/profile_screen.dart';
import 'package:hrmware/features/salary/screens/salary_screen.dart';

class AppRoute {
  static const root = '/root';
  static const loginScreen = '/login';
  static const profileScreen = '/profile';
}

const bottomBarRouter = [
  DashboardScreen(),
  OrganizationScreen(),
  AttendancePage(),
  SalaryScreen()
];

final router = GoRouter(initialLocation: AppRoute.loginScreen, routes: [
  GoRoute(
    path: AppRoute.loginScreen,
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    path: AppRoute.profileScreen,
    builder: (context, state) => const ProfileScreen(),
  ),
  GoRoute(
    path: AppRoute.root,
    builder: (context, state) => const RootScreen(),
  ),
]);
