import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/features/attendance/bloc/attendance_bloc.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

List<BlocProvider> appProviders = [
  BlocProvider<RootBloc>(
    create: (BuildContext context) => RootBloc(),
  ),
  BlocProvider<AttendanceBloc>(
    create: (BuildContext context) => AttendanceBloc(),
  ),
];
