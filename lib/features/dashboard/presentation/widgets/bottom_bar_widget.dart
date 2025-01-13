import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/menu_icons.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/core/theme/app_colors.dart';
import 'package:hrmware/features/dashboard/presentation/bloc/dashboard_bloc.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key});

  Widget _tabBuilder(int index, bool isActive) {
    final Color color = isActive ? AppColors.activeColor : AppColors.iconColor;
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
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final DashboardBloc dashboardBloc = context.read<DashboardBloc>();
        int activeIndex = 0;

        if (state is BottomActiveIndexState) {
          activeIndex = state.index;
        }

        return AnimatedBottomNavigationBar.builder(
          backgroundColor: AppColors.backgroundColor,
          activeIndex: activeIndex,
          gapLocation: GapLocation.center,
          notchSmoothness: NotchSmoothness.verySmoothEdge,
          onTap: (index) => dashboardBloc.add(OnBottomTapChangeEvent(index)),
          itemCount: MenuIcons.bottomNavigationBarMenu.length,
          tabBuilder: (int index, bool isActive) {
            return _tabBuilder(index, isActive);
          },
        );
      },
    );
  }
}
