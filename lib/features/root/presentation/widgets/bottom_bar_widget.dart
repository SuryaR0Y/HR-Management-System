import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/extensions.dart';
import 'package:hrmware/core/constants/menu_icons.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/features/root/presentation/bloc/root_bloc.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key, required this.activeIndex});
  final int activeIndex;

  Widget _tabBuilder(int index, bool isActive, BuildContext context) {
    final Color color = isActive
        ? context.colorScheme.primary
        : context.colorScheme.onSurfaceVariant;
    final MenuIcon item = MenuIcons.bottomNavigationBarMenu[index];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(item.icon, size: 22, color: color),
        const Gap(2),
        Text(item.title, style: TextStyle(color: color, fontSize: 10))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final RootBloc rootBloc = context.read<RootBloc>();
    return AnimatedBottomNavigationBar.builder(
      backgroundColor: context.colorScheme.surfaceDim,
      activeIndex: activeIndex,
      gapLocation: GapLocation.center,
      notchSmoothness: NotchSmoothness.verySmoothEdge,
      splashColor: context.colorScheme.tertiary,
      onTap: (index) => rootBloc.add(OnBottomTapChangeEvent(index)),
      itemCount: MenuIcons.bottomNavigationBarMenu.length,
      tabBuilder: (int index, bool isActive) {
        return _tabBuilder(index, isActive, context);
      },
    );
  }
}
