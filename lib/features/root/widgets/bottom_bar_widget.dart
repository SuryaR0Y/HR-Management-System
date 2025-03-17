import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key, required this.activeIndex});
  final int activeIndex;

  Widget _tabBuilder(int index, bool isActive, BuildContext context) {
    final Color color = isActive
        ? context.colorScheme.secondary
        : context.colorScheme.secondary.withOpacity(0.5);
    final MenuIcon item = ListConstants.bottomNavigationBarMenu[index];
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(item.icon, size: AppConstants.iconSizeMedium, color: color),
          const Gap(2),
          Text(item.title, style: TextStyle(color: color, fontSize: 10))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final RootBloc rootBloc = context.read<RootBloc>();
    return Material(
      elevation: 8,
     color: context.colorScheme.primary.withOpacity(0.7),
      child: AnimatedBottomNavigationBar.builder(
        backgroundColor: context.colorScheme.surface,
        splashRadius: 0,
        activeIndex: activeIndex,
        gapLocation: GapLocation.center,
        notchMargin: 10,
        notchSmoothness: NotchSmoothness.softEdge,
        splashColor: context.colorScheme.tertiary,
        onTap: (index) => rootBloc.add(OnBottomTapChangeEvent(index)),
        itemCount: ListConstants.bottomNavigationBarMenu.length,
        tabBuilder: (int index, bool isActive) {
          return _tabBuilder(index, isActive, context);
        },
      ),
    );
  }
}
