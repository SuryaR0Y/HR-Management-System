import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/extensions.dart';
import 'package:hrmware/core/routes/app_route.dart';
import 'package:hrmware/features/root/presentation/bloc/root_bloc.dart';
import 'package:hrmware/features/root/presentation/widgets/app_bar_action_widget.dart';
import 'package:hrmware/features/root/presentation/widgets/bottom_bar_widget.dart';
import 'package:hrmware/features/root/presentation/widgets/bottom_sheet_widget.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  void _showBottomBar(BuildContext context) {
    showMaterialModalBottomSheet(
      backgroundColor: context.colorScheme.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      context: context,
      builder: (context) => const BottomSheetWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RootBloc, RootState>(builder: (context, state) {
      int activeIndex = 0;

      if (state is BottomActiveIndexState) {
        activeIndex = state.index;
      }

      return Scaffold(
        appBar: AppBar(
          actions: const [
            AppBarActionWidget(),
          ],
        ),
        body: bottomBarRouter[activeIndex],
        floatingActionButton: FloatingActionButton(
          backgroundColor: context.colorScheme.primary,
          shape: const CircleBorder(),
          onPressed: () => _showBottomBar(context),
          child: Icon(Icons.list,
              color: context.colorScheme.surfaceContainerLowest),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomBarWidget(activeIndex: activeIndex),
      );
    });
  }
}
