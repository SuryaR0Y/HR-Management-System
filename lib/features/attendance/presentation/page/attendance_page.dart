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

  bool punchInStatus = false;
  bool punchOutStatus = false;

  final List<Tab> myTabs = [
    const Tab(
      child: Text(
        'Punch In / Out',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    const Tab(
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
    return SafeArea(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: AppBar(
          title:
              Text("Attendance", style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
          backgroundColor: context.colorScheme.onSecondary,
          centerTitle: true,
          leading: const SizedBox(),
          bottom: TabBar(controller: _tabController, tabs: myTabs),
        ),
        body: BlocConsumer<AttendanceBloc, AttendanceState>(
          listener: (context, state) {
            if (state is AttendanceDetails) {
              punchInStatus = state.attendance.attendance.punchInStatus ?? false;
              punchOutStatus = state.attendance.attendance.punchOutStatus ?? false;
            }
          },
          builder: (context, state) {
            return SafeArea(
                child: TabBarView(
              controller: _tabController,
              children: [
                punchInStatus
                    ? PunchOut(
                        punchInStatus: punchInStatus,
                        punchOutStatus: punchOutStatus,
                      )
                    : PunchIn(punchInStatus: punchInStatus),
                const TimeSheet(),
              ],
            ));
          },
        ),
      ),
    );
  }
}
