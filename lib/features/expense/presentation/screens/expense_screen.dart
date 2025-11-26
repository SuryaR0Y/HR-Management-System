import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/expense/presentation/widget/expense_claim.dart';
import 'package:hrmware/features/expense/presentation/widget/expense_list.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(
      child: Text(
        'Expense Claim',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'Expense History',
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
        title: Text('Expense', style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold)),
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
            ExpenseClaim(),
            ExpenseList(),
          ],
        ),
      ),
    );
  }
}
