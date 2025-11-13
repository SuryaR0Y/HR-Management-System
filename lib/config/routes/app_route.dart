import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/advance_salary/presentation/screens/advance_salary_screen.dart';
import 'package:hrmware/features/attendance/presentation/page/attendance_page.dart';
import 'package:hrmware/features/authentication/presentation/pages/forgot_password_screen.dart';
import 'package:hrmware/features/authentication/presentation/pages/login_screen.dart';
import 'package:hrmware/features/coming_soon_page.dart';
import 'package:hrmware/features/dashboard/presentation/pages/dashboard_pages.dart';
import 'package:hrmware/features/dashboard/presentation/pages/notification_page.dart';
import 'package:hrmware/features/expense/presentation/screens/expense_screen.dart';
import 'package:hrmware/features/leaves/presentation/screens/leaves_screen.dart';
import 'package:hrmware/features/news_and_tips/presentation/screens/news_and_tips_screen.dart';
import 'package:hrmware/features/organization/presentation/screens/organization_screen.dart';
import 'package:hrmware/features/profile/presentation/screens/change_password_screen.dart';
import 'package:hrmware/features/profile/presentation/screens/help_webview.dart';
import 'package:hrmware/features/profile/presentation/screens/profile_screen.dart';
import 'package:hrmware/features/root/screens/root_screen.dart';
import 'package:hrmware/features/salary/presentation/screens/salary_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRoute {
  static const root = '/root';
  static const login = '/login';
  static const profile = '/profile';
  static const comingsoon = '/comingsoon';
  static const newsAndTips = '/newsAndTips';
  static const changePassword = '/changePassword';
  static const help = '/help';
  static const notifications = '/notifications';
  static const dashboard = '/dashboard';
  static const salary = '/salary';
  static const forgotPassword = '/forgotPassword';
  static const organization = '/organization';
  static const expense = '/expense';
  static const advance = '/advance';
}

const bottomBarRouter = [
  DashboardPage(),
  SalaryScreen(),
  AttendancePage(),
  LeavesScreen(),
];

final router = GoRouter(
  initialLocation: AppRoute.login,
  navigatorKey: navigatorKey,
  redirect: (BuildContext context, GoRouterState state) async {
    final tokenManager = TokenManager();
    final token = await tokenManager.token;
    final isLoginRoute = state.uri.path == AppRoute.login;

    // If user has no token and is not going to login page
    if (token == null && !isLoginRoute) {
      return '/login';
    }

    // If user has token and is going to dashboard page
    if (token != null && isLoginRoute) {
      return '/root';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: AppRoute.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoute.profile,
      builder: (context, state) => ProfileScreen(),
    ),
    GoRoute(
      path: AppRoute.root,
      builder: (context, state) => const RootScreen(),
    ),
    GoRoute(
      path: AppRoute.comingsoon,
      builder: (context, state) => const ComingSoonPage(
        isBack: true,
      ),
    ),
    GoRoute(
      path: AppRoute.newsAndTips,
      builder: (context, state) => const NewsAndTipsScreen(),
    ),
    GoRoute(
      path: AppRoute.changePassword,
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: AppRoute.help,
      builder: (context, state) => const HelpWebview(),
    ),
    GoRoute(
      path: AppRoute.notifications,
      builder: (context, state) => const NotificationPage(),
    ),
    GoRoute(
      path: AppRoute.dashboard,
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: AppRoute.salary,
      builder: (context, state) => const SalaryScreen(),
    ),
    GoRoute(
      path: AppRoute.forgotPassword,
      name: AppRoute.forgotPassword,
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: AppRoute.organization,
      name: AppRoute.organization,
      builder: (context, state) => const OrganizationScreen(),
    ),
    GoRoute(
      path: AppRoute.expense,
      name: AppRoute.expense,
      builder: (context, state) => const ExpenseScreen(),
    ),
    GoRoute(
      path: AppRoute.advance,
      name: AppRoute.advance,
      builder: (context, state) => const AdvanceSalaryScreen(),
    ),
  ],
  debugLogDiagnostics: true,
);
