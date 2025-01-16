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

  Widget _buildSubInfo(String heading, String desc, BuildContext ctx) {
    final TextStyle textStyle =
        TextStyle(color: ctx.colorScheme.outline, fontSize: 12);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(heading, style: textStyle),
        Text(desc, style: textStyle),
      ],
    );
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
              const Gap(10),
              Container(
                  width: 300,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: context.colorScheme.secondaryContainer),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomBadges(
                            title: 'Active',
                            borderRadius: 5,
                            isItalic: true,
                            backGroundColor: context.colorScheme.primary,
                          ),
                          Icon(
                            Icons.download_for_offline_outlined,
                            color: context.colorScheme.secondary,
                          )
                        ],
                      ),
                      const Gap(10),
                      Text(
                        "Non Disclosure Agreement",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: context.colorScheme.onSurface),
                      ),
                      Text(
                        "PFA",
                        maxLines: 2,
                        style: TextStyle(
                            fontSize: 12,
                            overflow: TextOverflow.ellipsis,
                            color: context.colorScheme.onSurfaceVariant),
                      ),
                      const Gap(10),
                      _buildSubInfo('Updated On', '19/11/2016', context),
                      _buildSubInfo("Updated By", "Anand Kumar Singh", context),
                      _buildSubInfo("Departments", "All Departments", context),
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
