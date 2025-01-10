import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/screens/dashboard_screen.dart';

void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<DashboardBloc>(
        create: (BuildContext context) => DashboardBloc(),
      ),
    ],
    child: const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    ),
  ));
}
