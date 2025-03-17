import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/app_route.dart';
import 'package:hrmware/core/app_theme.dart';
import 'package:hrmware/features/attendance/bloc/attendance_bloc.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<RootBloc>(create: (BuildContext context) => RootBloc()),
      BlocProvider<AttendanceBloc>(
          create: (BuildContext context) => AttendanceBloc()),
    ],
    child: MaterialApp.router(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,

    
    
      routerConfig: router,
    ),
  ));
}
