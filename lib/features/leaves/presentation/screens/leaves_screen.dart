import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/leaves/presentation/widget/apply_leaves.dart';
import 'package:hrmware/features/leaves/presentation/widget/leaves_history.dart';

class LeavesScreen extends StatefulWidget {
  const LeavesScreen({super.key});

  @override
  State<LeavesScreen> createState() => _LeavesScreenState();
}

class _LeavesScreenState extends State<LeavesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(
      child: Text(
        StringConstants.applyLeaves,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        StringConstants.leavesHistory,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myTabs.length, vsync: this);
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
          centerTitle: true,
          backgroundColor: context.colorScheme.onSecondary,
          title: Text(StringConstants.leaves,
              style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
          leading: const SizedBox(),
          bottom: TabBar(controller: _tabController, tabs: myTabs),
        ),
        body: SafeArea(
          child: TabBarView(
            controller: _tabController,
            children: const [
              ApplyLeaves(),
              LeavesHistory(),
            ],
          ),
        ),
      ),
    );
  }
}
