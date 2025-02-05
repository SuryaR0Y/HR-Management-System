import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/dummy.dart';
import 'package:hrmware/core/widget/custom_dropdown.dart';
import 'package:hrmware/core/widget/data_card.dart';
import 'package:hrmware/core/widget/icon_box.dart';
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
          SingleChildScrollView(
            child: Column(
              children: [
                const Gap(20),
                ...Dummy.termsAndConditionsData.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: DataCard(
                          cardTitle: item['title']!,
                          description: item['description']!,
                          statusBadge: item['statusBadge']!,
                          updatedOn: item['updatedOn']!,
                          updatedBy: item['updatedBy']!,
                          departments: item['departments']!),
                    ))
              ],
            ),
          ),
          Container(
            color: Colors.white,
            child: SingleChildScrollView(
                child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomDropdown(
                        list: Dummy.yearDropdownValues,
                        onChange: (value) {},
                      ),
                      const IconBox(icon: Icon(Icons.search))
                    ],
                  )
                ],
              ),
            )),
          ),
        ],
      ),
    );
  }
}
