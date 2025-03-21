import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/attendance/view/widget/punch_in.dart';
import 'package:hrmware/features/attendance/view/widget/punch_out.dart';
import 'package:hrmware/features/attendance/view/widget/time_sheet.dart';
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
    Tab(text: 'Punch In'),
    Tab(text: 'Punch Out'),
    Tab(text: 'My TimeSheet'),
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
    _tabController.addListener(() {
    FocusScope.of(context).unfocus(); // Close the keyboard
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
      appBar: AppBar(
        actions: const [AppBarActionWidget()],
        bottom: TabBar(
          labelColor: context.colorScheme.secondary,
          unselectedLabelColor: context.colorScheme.secondary,
          controller: _tabController,
          indicatorColor: context.colorScheme.secondary,
          tabs: myTabs,
          labelPadding: EdgeInsets.zero,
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
}
