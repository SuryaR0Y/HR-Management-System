import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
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
    Tab(
      child: Text(
        'Punch In',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'Punch Out',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'My Timesheet',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
    _tabController.addListener(() {
      FocusScope.of(context).unfocus();
    });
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
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: Text("Attendance", style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: context.colorScheme.onSecondary,
        centerTitle: true,
        leading: const SizedBox(),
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
  }
}
