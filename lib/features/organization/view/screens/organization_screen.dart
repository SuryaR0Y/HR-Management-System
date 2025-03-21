import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/organization/view/widget/holiday_list.dart';
import 'package:hrmware/features/organization/view/widget/terms_conditions.dart';
import 'package:hrmware/features/root/widgets/app_bar_action_widget.dart';

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(text: 'Terms & Conditions',
        
    ),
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
      
        actions: const [AppBarActionWidget()],
        bottom: TabBar(
                  
      //   dividerColor: context.colorScheme.secondary,
          controller: _tabController,
          tabs: myTabs,
          labelColor: context.colorScheme.secondary,
          unselectedLabelColor: context.colorScheme.secondary,
          indicatorColor: context.colorScheme.secondary,
         // dividerColor: Colors.transparent,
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
