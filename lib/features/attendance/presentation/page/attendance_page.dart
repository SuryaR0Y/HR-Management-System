import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:hrmware/features/attendance/presentation/widget/punch_in.dart';
import 'package:hrmware/features/attendance/presentation/widget/punch_out.dart';
import 'package:hrmware/features/attendance/presentation/widget/time_sheet.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(text: 'Punch In'),
    Tab(text: 'Punch Out'),
    Tab(text: 'My TimeSheet'),
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
    _tabController.addListener(() {
      FocusScope.of(context).unfocus();
    });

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
    return BlocConsumer<AttendanceBloc, AttendanceState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is AttendanceDetails) {
            return Scaffold(
              appBar: AppBar(
                title: Text("Attendance", style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary)),
                centerTitle: true,
                bottom: TabBar(
                  controller: _tabController,
                  tabs: myTabs,
                  onTap: (index) {
                    print('index here $index');
                    print('id state ${state.attendance.attendance.attendanceId}');
                    if (state.attendance.attendance.attendanceId!.isEmpty && index == 1) {
                      return;
                    }
                    _tabController.animateTo(index);
                  },
                ),
              ),
              body: SafeArea(
                  child: TabBarView(
                controller: _tabController,
                children: const [
                  PunchIn(),
                  PunchOut(),
                  TimeSheet(),
                ],
              )),
            );
          }
          return Scaffold(
            appBar: AppBar(
              title: Text("Attendance", style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary)),
              centerTitle: true,
              bottom: TabBar(controller: _tabController, tabs: myTabs),
            ),
            body: SafeArea(
                child: TabBarView(
              controller: _tabController,
              children: const [
                PunchIn(),
                PunchOut(),
                TimeSheet(),
              ],
            )),
          );
        });
  }
}
