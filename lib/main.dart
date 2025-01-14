import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/routes/app_route.dart';
import 'package:hrmware/core/theme/app_theme.dart';
import 'package:hrmware/features/root/presentation/bloc/root_bloc.dart';

void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<RootBloc>(
        create: (BuildContext context) => RootBloc(),
      ),
    ],
    child: MaterialApp.router(
      theme: AppTheme.darkTheme,
      // darkTheme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    ),
  ));
}
