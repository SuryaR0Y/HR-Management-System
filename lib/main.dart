import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/config/theme/app_theme.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/authentication/data/datasources/remote/auth_remote_datasource.dart';
import 'package:hrmware/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:hrmware/features/authentication/domain/repositories/auth_repository.dart';
import 'package:hrmware/features/authentication/domain/usecases/forgot_password_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_usecase.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/organization/data/datasources/remote/organization_remote_datasource.dart';
import 'package:hrmware/features/organization/data/repositories/organization_repository_impl.dart';
import 'package:hrmware/features/organization/domain/repositories/organization_repository.dart';
import 'package:hrmware/features/organization/domain/usecases/terms_condition_usecase.dart';
import 'package:hrmware/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

final sl = GetIt.instance;
void main() {
  initDependencies();

  runApp(const MyApp());
}

void initDependencies() {
  // External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => TokenManager());
  sl.registerLazySingleton(() => DioClient(sl()));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl(), tokenManager: sl()),
  );
  sl.registerLazySingleton<OrganizationRemoteDatasource>(
    () => OrganizationRemoteDatasourceImpl(client: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<OrganizationRepository>(
    () => OrganizationRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
  sl.registerLazySingleton(() => (TermsConditionUseCase(sl())));

  // BLoC
  sl.registerFactory(
      () => AuthBloc(loginUseCase: sl(), forgotPasswordUseCase: sl()));
  sl.registerFactory(() => OrganizationBloc(sl()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (BuildContext context) => sl<AuthBloc>(),
        ),
        BlocProvider<RootBloc>(
          create: (BuildContext context) => RootBloc(),
        ),
        BlocProvider<AttendanceBloc>(
          create: (BuildContext context) => AttendanceBloc(),
        ),
        BlocProvider<OrganizationBloc>(
          create: (BuildContext context) => sl<OrganizationBloc>(),
        ),
      ],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
