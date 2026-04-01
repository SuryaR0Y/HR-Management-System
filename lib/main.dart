import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hrmware/app_bloc_observer.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/config/theme/app_theme.dart';
import 'package:hrmware/core/background/location_background_service.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/notification/notification_service.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/advance_salary/data/datasources/advance_remote_datasource.dart';
import 'package:hrmware/features/advance_salary/data/repositories/advance_repository_impl.dart';
import 'package:hrmware/features/advance_salary/domain/repositories/advance_repository.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_details_usecase.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_list_usecase.dart';
import 'package:hrmware/features/advance_salary/domain/usecases/advance_request_usecase.dart';
import 'package:hrmware/features/advance_salary/presentation/blocs/advance_bloc.dart';
import 'package:hrmware/features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'package:hrmware/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:hrmware/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:hrmware/features/attendance/domain/usecases/all_user_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/attendance_details_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/delete_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/get_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/punch_inout_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/save_eod_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/time_sheet_usecase.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/authentication/data/datasources/remote/auth_remote_datasource.dart';
import 'package:hrmware/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:hrmware/features/authentication/domain/repositories/auth_repository.dart';
import 'package:hrmware/features/authentication/domain/usecases/forgot_password_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/logout_usecase.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/dashboard/data/datasources/dashboard_remote_datasources.dart';
import 'package:hrmware/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:hrmware/features/dashboard/domain/usecases/mark_all_read_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/news_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notification_count_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/notifications_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/tips_usecase.dart';
import 'package:hrmware/features/dashboard/domain/usecases/user_info_usecase.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification/notification_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/expense/data/datasources/expense_remote_datasource.dart';
import 'package:hrmware/features/expense/data/repositories/expense_repository_impl.dart';
import 'package:hrmware/features/expense/domain/repositories/expense_repository.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_categories_usecase.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_claim_usecase.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_details_usecase.dart';
import 'package:hrmware/features/expense/domain/usecases/expense_list_usecase.dart';
import 'package:hrmware/features/expense/presentation/blocs/expense_bloc.dart';
import 'package:hrmware/features/leaves/data/datasources/leaves_remote_datasource.dart';
import 'package:hrmware/features/leaves/data/repositories/leaves_repository_impl.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';
import 'package:hrmware/features/leaves/domain/usecases/apply_leaves_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leave_details_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leave_type_usecase.dart';
import 'package:hrmware/features/leaves/domain/usecases/leaves_list_usecase.dart';
import 'package:hrmware/features/leaves/presentation/blocs/leaves_bloc.dart';
import 'package:hrmware/features/news_and_tips/data/datasources/news_and_tips_remote_datasource.dart';
import 'package:hrmware/features/news_and_tips/data/repositories/news_and_tips_repository_impl.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/news_details_usecase.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/news_list_usecase.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/tips_details_usecase.dart';
import 'package:hrmware/features/news_and_tips/domain/usecases/tips_list_usecase.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/news/news_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/tips/tips_bloc.dart';
import 'package:hrmware/features/organization/data/datasources/organization_remote_datasource.dart';
import 'package:hrmware/features/organization/data/repositories/organization_repository_impl.dart';
import 'package:hrmware/features/organization/domain/repositories/organization_repository.dart';
import 'package:hrmware/features/organization/domain/usecases/holiday_list_usecase.dart';
import 'package:hrmware/features/organization/domain/usecases/terms_condition_usecase.dart';
import 'package:hrmware/features/organization/presentation/blocs/holiday/holiday_bloc.dart';
import 'package:hrmware/features/organization/presentation/blocs/terms_conditions/terms_conditions_bloc.dart';
import 'package:hrmware/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:hrmware/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';
import 'package:hrmware/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/document_add_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/edit_profile_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_documents_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_hr_support_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_profile_details_usecase.dart';
import 'package:hrmware/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';
import 'package:hrmware/features/salary/data/datasources/salary_remote_datasources.dart';
import 'package:hrmware/features/salary/data/repositories/salary_repository_impl.dart';
import 'package:hrmware/features/salary/domain/repositories/salary_repository.dart';
import 'package:hrmware/features/salary/domain/usecases/download_payslip_usecase.dart';
import 'package:hrmware/features/salary/domain/usecases/salary_components_usecase.dart';
import 'package:hrmware/features/salary/domain/usecases/salary_details_usecase.dart';
import 'package:hrmware/features/salary/presentation/bloc/salary_bloc.dart';
import 'package:hrmware/firebase_options.dart';
import 'package:loader_overlay/loader_overlay.dart';

final sl = GetIt.instance;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initializeBackgroundService();
  Bloc.observer = AppBlocObserver();
  initDependencies();
  await NotificationService().initNotifications();

  runApp(const MyApp());
}

Future<void> initializeBackgroundService() async {
  final service = FlutterBackgroundService();

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: locationServiceEntryPoint,
      isForegroundMode: true,
      autoStart: false,
      foregroundServiceNotificationId: 999,
      initialNotificationTitle: 'Attendance Tracking',
      initialNotificationContent: 'Location tracking active',
    ),
    iosConfiguration: IosConfiguration(autoStart: false, onForeground: locationServiceEntryPoint, onBackground: (_) async => true),
  );
}

void initDependencies() {
  // External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => TokenManager());
  sl.registerLazySingleton(() => DioClient(sl()));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(client: sl(), tokenManager: sl()));
  sl.registerLazySingleton<OrganizationRemoteDatasource>(() => OrganizationRemoteDatasourceImpl(client: sl()));
  sl.registerLazySingleton<AttendanceRemoteDatasource>(() => AttendanceRemoteDatasourceImpl(client: sl()));
  sl.registerLazySingleton<DashboardRemoteDatasources>(() => DashboardRemoteDatasourcesImpl(client: sl()));
  sl.registerLazySingleton<LeavesRemoteDatasource>(() => LeavesRemoteDatasourceImpl(client: sl()));
  sl.registerLazySingleton<NewsAndTipsRemoteDatasource>(() => NewsAndTipsRemoteDatasourceImpl(client: sl()));
  sl.registerLazySingleton<ProfileRemoteDatasource>(() => ProfileRemoteDatasourceImpl(client: sl(), tokenManager: sl()));
  sl.registerLazySingleton<SalaryRemoteDatasources>(() => SalaryRemoteDatasourcesImpl(client: sl()));
  sl.registerLazySingleton<ExpenseRemoteDatasource>(() => ExpenseRemoteDatasourceImpl(client: sl()));
  sl.registerLazySingleton<AdvanceRemoteDatasource>(() => AdvanceRemoteDatasourceImpl(client: sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<OrganizationRepository>(() => OrganizationRepositoryImpl(sl()));
  sl.registerLazySingleton<AttendanceRepository>(() => AttendanceRepositoryImpl(sl()));
  sl.registerLazySingleton<DashboardRepository>(() => DashboardRepositoryImpl(sl()));
  sl.registerLazySingleton<LeavesRepository>(() => LeavesRepositoryImpl(sl()));
  sl.registerLazySingleton<NewsAndTipsRepository>(() => NewsAndTipsRepositoryImpl(sl()));
  sl.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(sl()));
  sl.registerLazySingleton<SalaryRepository>(() => SalaryRepositoryImpl(sl()));
  sl.registerLazySingleton<ExpenseRepository>(() => ExpenseRepositoryImpl(sl()));
  sl.registerLazySingleton<AdvanceRepository>(() => AdvanceRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUsecase(sl()));
  sl.registerLazySingleton(() => TermsConditionUseCase(sl()));
  sl.registerLazySingleton(() => PunchInoutUseCase(sl()));
  sl.registerLazySingleton(() => AttendanceDetailsUseCase(sl()));
  sl.registerLazySingleton(() => NewsUseCase(sl()));
  sl.registerLazySingleton(() => TipsUseCase(sl()));
  sl.registerLazySingleton(() => HolidayListUseCase(sl()));
  sl.registerLazySingleton(() => NotificationsUseCase(sl()));
  sl.registerLazySingleton(() => NotificationCountUseCase(sl()));
  sl.registerLazySingleton(() => AllUserUseCase(sl()));
  sl.registerLazySingleton(() => SaveEodTaskUseCase(sl()));
  sl.registerLazySingleton(() => GetTaskUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTaskUseCase(sl()));
  sl.registerLazySingleton(() => MarkAllReadUseCase(sl()));
  sl.registerLazySingleton(() => UserInfoUseCase(sl()));
  sl.registerLazySingleton(() => TimeSheetUsecase(sl()));
  sl.registerLazySingleton(() => LeavesListUsecase(sl()));
  sl.registerLazySingleton(() => ApplyLeavesUsecase(sl()));
  sl.registerLazySingleton(() => LeaveDetailsUsecase(sl()));
  sl.registerLazySingleton(() => LeaveTypeUsecase(sl()));
  sl.registerLazySingleton(() => NewsListUsecase(sl()));
  sl.registerLazySingleton(() => TipsListUsecase(sl()));
  sl.registerLazySingleton(() => ChangePasswordUsecase(sl()));
  sl.registerLazySingleton(() => GetHrSupportUsecase(sl()));
  sl.registerLazySingleton(() => SalaryDetailsUsecase(sl()));
  sl.registerLazySingleton(() => SalaryComponentsUsecase(sl()));
  sl.registerLazySingleton(() => DownloadPayslipUsecase(sl()));
  sl.registerLazySingleton(() => NewsDetailsUsecase(sl()));
  sl.registerLazySingleton(() => TipsDetailsUsecase(sl()));
  sl.registerLazySingleton(() => ExpenseListUsecase(sl()));
  sl.registerLazySingleton(() => ExpenseDetailsUsecase(sl()));
  sl.registerLazySingleton(() => ExpenseCategoriesUsecase(sl()));
  sl.registerLazySingleton(() => ExpenseClaimUsecase(sl()));
  sl.registerLazySingleton(() => GetProfileDetailsUsecase(sl()));
  sl.registerLazySingleton(() => EditProfileUsecase(sl()));
  sl.registerLazySingleton(() => AdvanceListUsecase(sl()));
  sl.registerLazySingleton(() => AdvanceDetailsUsecase(sl()));
  sl.registerLazySingleton(() => AdvanceRequestUsecase(sl()));
  sl.registerLazySingleton(() => GetDocumentsUsecase(sl()));
  sl.registerLazySingleton(() => DocumentAddUsecase(sl()));

  // BLoC
  sl.registerFactory(() => AuthBloc(loginUseCase: sl(), forgotPasswordUseCase: sl(), logoutUsecase: sl()));
  sl.registerFactory(() => HolidayBloc(sl()));
  sl.registerFactory(() => TermsConditionsBloc(sl()));
  sl.registerFactory(
    () => AttendanceBloc(
      attendanceDetailsUseCase: sl(),
      punchInoutUseCase: sl(),
      allUserUseCase: sl(),
      saveEodTaskUseCase: sl(),
      getTaskUseCase: sl(),
      deleteTaskUseCase: sl(),
      timeSheetUsecase: sl(),
    ),
  );
  sl.registerFactory(() => DashboardBloc(newsUseCase: sl(), tipsUseCase: sl(), notificationCountUseCase: sl(), notificationsUseCase: sl()));
  sl.registerFactory(() => NotificationCountBloc(sl()));
  sl.registerFactory(() => NotificationBloc(sl(), sl()));
  sl.registerFactory(() => UserInfoBloc(userInfoUseCase: sl()));
  sl.registerFactory(() => LeavesBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory(() => NewsBloc(sl(), sl()));
  sl.registerFactory(() => TipsBloc(sl(), sl()));
  sl.registerFactory(
    () => ProfileBloc(
      changePasswordUsecase: sl(),
      getHrSupportUsecase: sl(),
      getProfileDetailsUsecase: sl(),
      editProfileUsecase: sl(),
      getDocumentsUsecase: sl(),
      documentAddUsecase: sl(),
    ),
  );
  sl.registerFactory(() => SalaryBloc(sl(), sl(), sl()));
  sl.registerFactory(() => ExpenseBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory(() => AdvanceBloc(sl(), sl(), sl()));

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (BuildContext context) => sl<AuthBloc>()),
        BlocProvider<RootBloc>(create: (BuildContext context) => RootBloc()),
        BlocProvider<AttendanceBloc>(create: (BuildContext context) => sl<AttendanceBloc>()),
        BlocProvider<HolidayBloc>(create: (BuildContext context) => sl<HolidayBloc>()),
        BlocProvider<TermsConditionsBloc>(create: (BuildContext context) => sl<TermsConditionsBloc>()),
        BlocProvider<DashboardBloc>(create: (BuildContext context) => sl<DashboardBloc>()),
        BlocProvider<NotificationCountBloc>(create: (BuildContext context) => sl<NotificationCountBloc>()),
        BlocProvider<NotificationBloc>(create: (BuildContext context) => sl<NotificationBloc>()),
        BlocProvider<UserInfoBloc>(create: (BuildContext context) => sl<UserInfoBloc>()),
        BlocProvider<LeavesBloc>(create: (BuildContext context) => sl<LeavesBloc>()),
        BlocProvider<NewsBloc>(create: (BuildContext context) => sl<NewsBloc>()),
        BlocProvider<TipsBloc>(create: (BuildContext context) => sl<TipsBloc>()),
        BlocProvider<ProfileBloc>(create: (BuildContext context) => sl<ProfileBloc>()),
        BlocProvider<SalaryBloc>(create: (BuildContext context) => sl<SalaryBloc>()),
        BlocProvider<ExpenseBloc>(create: (BuildContext context) => sl<ExpenseBloc>()),
        BlocProvider<AdvanceBloc>(create: (BuildContext context) => sl<AdvanceBloc>()),
      ],
      child: GlobalLoaderOverlay(
        child: MaterialApp.router(routerConfig: router, theme: AppTheme.lightTheme, themeMode: ThemeMode.light, debugShowCheckedModeBanner: false),
      ),
    );
  }
}
