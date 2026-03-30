import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';
import 'package:hrmware/features/root/widgets/bottom_bar_widget.dart';
import 'package:hrmware/features/root/widgets/bottom_sheet_widget.dart';

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  void _showBottomBar(BuildContext context) {
    Helper.showBottomModal(context, const BottomSheetWidget());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RootBloc, RootState>(
      builder: (context, state) {
        int activeIndex = 0;

        if (state is BottomActiveIndexState) {
          activeIndex = state.index;
        }

        return PopScope(
          canPop: activeIndex == 0, // allow pop only on dashboard
          onPopInvoked: (didPop) {
            if (didPop) return;

            // If not on dashboard, switch to dashboard instead of exiting
            context.read<RootBloc>().add(OnBottomTapChangeEvent(0));
          },
          child: Scaffold(
            body: IndexedStack(index: activeIndex, children: bottomBarRouter),
            floatingActionButton: context.isKeyboardOpened
                ? null
                : FloatingActionButton(
                    backgroundColor: ColorPalette.iconContainer,
                    shape: const CircleBorder(),
                    onPressed: () => _showBottomBar(context),
                    child: Icon(Icons.list, color: context.colorScheme.primary),
                  ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: BottomBarWidget(activeIndex: activeIndex),
          ),
        );
      },
    );
  }
}
