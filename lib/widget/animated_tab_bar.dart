import 'package:flutter/material.dart';
import 'package:hrmware/core/model/key_value.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/widget/data_card.dart';
import 'package:tab_container/tab_container.dart';

class AnimatedTabBar extends StatefulWidget {
  const AnimatedTabBar({super.key});

  @override
  State<AnimatedTabBar> createState() => _AnimatedTabBarState();
}

class _AnimatedTabBarState extends State<AnimatedTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TabContainer(
      controller: _tabController,
      tabEdge: TabEdge.left,
      tabMaxLength: double.infinity,
      borderRadius: BorderRadius.circular(10),
      tabBorderRadius: BorderRadius.circular(10),
      childPadding: const EdgeInsets.all(10.0),
      selectedTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 15.0,
      ),
      unselectedTextStyle: const TextStyle(
        color: Colors.black,
        fontSize: 13.0,
      ),
      color: context.colorScheme.primary,
      tabs: [
        Text('Tab 1'),
        Text('Tab 2'),
        Text('Tab 3'),
      ],
      children: [
        SizedBox(
          width: double.infinity,
          child: DataCard(
            color: context.colorScheme.onPrimary,
            cardTitle: "FatAgent Project",
            description: "Design Fixed",
            statusBadge: "Completed",
            data: [
              KeyValue(key: "Assigned By", value: "Anand Kumar Signh"),
              KeyValue(key: "Hours Taken", value: "9 H O mins"),
            ],
          ),
        ),
        Container(
          child: Text('Child 2'),
        ),
        Container(
          child: Text('Child 3'),
        ),
      ],
    );
  }
}
