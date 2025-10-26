import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/organization/presentation/widget/holiday_list.dart';
import 'package:hrmware/features/organization/presentation/widget/terms_conditions.dart';

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(
      child: Text(
        'Terms & Conditions',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'Holiday List',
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
        backgroundColor: context.colorScheme.onSecondary,
        centerTitle: true,
        leading: InkWell(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: Icon(
              Icons.arrow_back,
              color: context.colorScheme.onPrimary,
            )),
        title: Text(
          "Organization",
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: const [
            TermsConditions(),
            HolidayList(),
          ],
        ),
      ),
    );
  }
}
