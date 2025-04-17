import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/constants/list_constants.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key, required this.activeIndex});
  final int activeIndex;

  Widget _tabBuilder(int index, bool isActive, BuildContext context) {
    final Color color = isActive
        ? context.colorScheme.primary
        : context.colorScheme.secondary.withOpacity(.6);
    final IconData item = ListConstants.bottomNavigationBarMenu[index];
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(item, size: AppConstants.size24, color: color),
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
        blurEffect: true,
        splashRadius: 0,
        activeIndex: activeIndex,
        gapLocation: GapLocation.center,
        notchMargin: 10,
        notchSmoothness: NotchSmoothness.softEdge,
        onTap: (index) => rootBloc.add(OnBottomTapChangeEvent(index)),
        itemCount: ListConstants.bottomNavigationBarMenu.length,
        tabBuilder: (int index, bool isActive) {
          return _tabBuilder(index, isActive, context);
        },
      ),
    );
  }
}
