import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/config/theme/app_theme.dart';
import 'package:hrmware/features/attendance/bloc/attendance_bloc.dart';
import 'package:hrmware/features/authentication/data/datasources/remote_data_source.dart';
import 'package:hrmware/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:hrmware/features/authentication/domain/repositories/auth_repository.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_user.dart';
import 'package:hrmware/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

final sl = GetIt.instance;
void main() {
  initDependencies();

  runApp(const MyApp());
}

void initDependencies() {
  // External
  sl.registerLazySingleton(() => Dio());

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUser(sl()));

  // BLoC
  sl.registerFactory(
    () => AuthBloc(loginUser: sl()),
  );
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
