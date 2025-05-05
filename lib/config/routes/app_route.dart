import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/attendance/presentation/page/attendance_page.dart';
import 'package:hrmware/features/authentication/presentation/pages/login_screen.dart';
import 'package:hrmware/features/coming_soon_page.dart';
import 'package:hrmware/features/dashboard/presentation/pages/dashboard_pages.dart';
import 'package:hrmware/features/organization/presentation/screens/organization_screen.dart';
import 'package:hrmware/features/root/screens/root_screen.dart';
import 'package:hrmware/features/profile/screens/profile_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRoute {
  static const root = '/root';
  static const loginPage = '/login';
  static const profilePage = '/profile';
  static const comingsoonPage = '/comingsoon';
}

const bottomBarRouter = [
  DashboardPage(),
  OrganizationScreen(),
  AttendancePage(),
  ComingSoonPage(),
  // SalaryScreen()
];

final router = GoRouter(
  initialLocation: AppRoute.loginPage,
  navigatorKey: navigatorKey,
  redirect: (context, state) async {
    TokenManager tokenManager = TokenManager();
    final String? token = await tokenManager.token;

    if (token != null) {
      return AppRoute.root;
    } else {
      return AppRoute.loginPage;
    }
  },
  routes: [
    GoRoute(
      path: AppRoute.loginPage,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoute.profilePage,
      name: 'profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: AppRoute.root,
      builder: (context, state) => const RootScreen(),
    ),
    GoRoute(
      path: AppRoute.comingsoonPage,
      builder: (context, state) => const ComingSoonPage(),
    ),
  ],
  debugLogDiagnostics: true,
);
