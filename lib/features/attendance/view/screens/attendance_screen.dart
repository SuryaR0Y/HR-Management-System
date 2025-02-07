import 'package:flutter/material.dart';
import 'package:hrmware/features/attendance/view/widget/give_attendance.dart';
import 'package:hrmware/features/root/widgets/app_bar_action_widget.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(text: 'Give Attendance'),
    Tab(text: 'My Timesheet'),
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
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
        actions: const [AppBarActionWidget()],
        bottom: TabBar(
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: SafeArea(
          child: TabBarView(
        controller: _tabController,
        children: const [
          GiveAttendance(),
          Text("My Timesheet"),
        ],
      )),
    );
  }
}
