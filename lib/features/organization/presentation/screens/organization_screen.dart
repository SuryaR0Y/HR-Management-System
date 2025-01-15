import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/extensions.dart';
import 'package:hrmware/core/widget/custom_badges.dart';
import 'package:hrmware/features/root/presentation/widgets/app_bar_action_widget.dart';

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(text: 'Terms & Conditions'),
    Tab(text: 'Holiday List')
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
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Column(
            children: [
              Gap(10),
              Container(
                  width: 300,
                  padding: EdgeInsets.all(10),
                  color: context.colorScheme.secondaryContainer,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomBadges(title: 'Active'),
                          Icon(Icons.file_copy_outlined)
                        ],
                      ),
                      Text("Non Disclosure Agreement"),
                      Text("PFA"),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Updated On"),
                          Text("19/11/2016"),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Updated By"),
                          Text("Anand Kumar Singh"),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Departments"),
                          Text("All Departments"),
                        ],
                      ),
                    ],
                  ))
            ],
          ),
          Container(
            color: Colors.white,
            child: const Center(child: Text('Holiday List Content')),
          ),
        ],
      ),
    );
  }
}
