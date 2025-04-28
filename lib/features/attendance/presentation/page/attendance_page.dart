import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/attendance/presentation/widget/punch_in.dart';
import 'package:hrmware/features/attendance/presentation/widget/punch_out.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(text: 'Punch In'),
    Tab(text: 'Punch Out'),
    // Tab(text: 'My TimeSheet'),
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
    _tabController.addListener(() {
      FocusScope.of(context).unfocus();
    });
    //Getting user attendance details like tasks, punch in and punch out details etc..
    context.read<AttendanceBloc>().add(GetAttendanceDetailsEvent());
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attendance",
            style: context.textTheme.titleMedium!
                .copyWith(color: context.colorScheme.onPrimary)),
        centerTitle: true,
        bottom: TabBar(controller: _tabController, tabs: myTabs),
      ),
      body: SafeArea(
          child: TabBarView(
        controller: _tabController,
        children: const [
          PunchIn(),
          PunchOut(),
          // TimeSheet(),
        ],
      )),
    );
  }
}
