import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:tab_container/tab_container.dart';

class AnimatedTabBar extends StatefulWidget {
  const AnimatedTabBar({super.key, this.children, this.colors});

  final List<Widget>? children;
  final List<Color>? colors;

  @override
  State<AnimatedTabBar> createState() => _AnimatedTabBarState();
}

class _AnimatedTabBarState extends State<AnimatedTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController =
        TabController(length: widget.children?.length ?? 0, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final int childrenLen = widget.children?.length ?? 0;
    return TabContainer(
      controller: _tabController,
      tabEdge: TabEdge.bottom,
      tabMaxLength: double.infinity,
      borderRadius: BorderRadius.circular(AppConstants.radius10),
      tabBorderRadius: BorderRadius.circular(AppConstants.radius10),
      childPadding: const EdgeInsets.all(AppConstants.spacing10),
      selectedTextStyle: context.textTheme.bodySmall!
          .copyWith(color: context.colorScheme.surfaceContainerLowest),
      unselectedTextStyle: context.textTheme.bodySmall!
          .copyWith(color: context.colorScheme.onSurface),
      colors: widget.colors,
      tabs: List.generate(
          childrenLen,
          (index) => Text("Task ${index + 1}",
              style: context.textTheme.bodySmall!
                  .copyWith(color: context.colorScheme.secondary))),
      children: widget.children,
    );
  }
}
