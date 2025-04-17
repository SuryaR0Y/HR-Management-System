import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/attendance/presentation/page/attendance_page.dart';
import 'package:hrmware/features/authentication/presentation/pages/login_screen.dart';
import 'package:hrmware/features/dashboard/presentation/pages/dashboard_pages.dart';
import 'package:hrmware/features/organization/presentation/screens/organization_screen.dart';
import 'package:hrmware/features/root/screens/root_screen.dart';
import 'package:hrmware/features/profile/screens/profile_screen.dart';
import 'package:hrmware/features/salary/screens/salary_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRoute {
  static const root = '/root';
  static const loginScreen = '/login';
  static const profileScreen = '/profile';
}

const bottomBarRouter = [
  DashboardPage(),
  OrganizationScreen(),
  AttendancePage(),
  SalaryScreen()
];

final router = GoRouter(
  initialLocation: AppRoute.loginScreen,
  navigatorKey: navigatorKey,
  redirect: (context, state) async {
    TokenManager tokenManager = TokenManager();
    final String? token = await tokenManager.token;

    if (token != null) {
      return AppRoute.root;
    } else {
      return AppRoute.loginScreen;
    }
  },
  routes: [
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
  ],
);
