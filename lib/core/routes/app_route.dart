import 'package:go_router/go_router.dart';
import 'package:hrmware/features/attendance/presentation/screens/attendance_screen.dart';
import 'package:hrmware/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:hrmware/features/organization/presentation/screens/organization_screen.dart';
import 'package:hrmware/features/root/presentation/screens/root_screen.dart';
import 'package:hrmware/features/profile/presentation/screens/profile_screen.dart';
import 'package:hrmware/features/salary/presentation/screens/salary_screen.dart';

class AppRoute {
  static const root = '/';
  static const profileScreen = '/profile';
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
    builder: (context, state) => const RootScreen(),
  ),
  GoRoute(
    path: AppRoute.profileScreen,
    builder: (context, state) => const ProfileScreen(),
  ),
]);
