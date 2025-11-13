import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/advance_salary/presentation/widget/advance_salary_history.dart';
import 'package:hrmware/features/advance_salary/presentation/widget/advance_salary_request.dart';

class AdvanceSalaryScreen extends StatefulWidget {
  const AdvanceSalaryScreen({super.key});

  @override
  State<AdvanceSalaryScreen> createState() => _AdvanceSalaryScreenState();
}

class _AdvanceSalaryScreenState extends State<AdvanceSalaryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(
      child: Text(
        'Advance Request',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'Advance Salary History',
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
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title:
            Text('Advance Salary', style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
        leading: BackButton(
          color: context.colorScheme.onPrimary,
          onPressed: () {
            GoRouter.of(context).go(AppRoute.root);
          },
        ),
        bottom: TabBar(controller: _tabController, tabs: myTabs),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: const [
            AdvanceSalaryRequest(),
            AdvanceSalaryHistory(),
          ],
        ),
      ),
    );
  }
}
