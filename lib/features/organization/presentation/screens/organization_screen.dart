import 'package:flutter/material.dart';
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
    Tab(text: 'Terms & Conditions'),
    Tab(text: 'Holiday List'),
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
      appBar: AppBar(
        centerTitle: true,
        leading: const SizedBox(),
        title: Text(
          "Organization",
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary),
        ),
        bottom: TabBar(controller: _tabController, tabs: myTabs),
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
