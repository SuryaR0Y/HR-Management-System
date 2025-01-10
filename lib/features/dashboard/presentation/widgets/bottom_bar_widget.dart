import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/icons_constant.dart';
import 'package:hrmware/core/theme/color_palette.dart';
import 'package:hrmware/features/dashboard/presentation/bloc/dashboard_bloc.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final DashboardBloc dashboardBloc = context.read<DashboardBloc>();
        int activeIndex = 0;

        if (state is BottomActiveIndexState) {
          activeIndex = state.index;
        }

        return AnimatedBottomNavigationBar(
          backgroundColor: ColorPalette.backgroundColor,
          icons: IconsConstant.bottomBar,
          inactiveColor: ColorPalette.iconColor,
          activeColor: ColorPalette.activeColor,
          activeIndex: activeIndex,
          gapLocation: GapLocation.center,
          notchSmoothness: NotchSmoothness.verySmoothEdge,
          onTap: (index) => dashboardBloc.add(OnBottomTapChangeEvent(index)),
        );
      },
    );
  }
}
