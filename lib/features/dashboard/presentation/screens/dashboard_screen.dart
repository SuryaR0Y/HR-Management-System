import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/app_colors.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/app_bar_action_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/bottom_bar_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/bottom_sheet_widget.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _showBottomBar(BuildContext context) {
    showMaterialModalBottomSheet(
      backgroundColor: AppColors.backgroundColor,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      context: context,
      builder: (context) => const BottomSheetWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: const [
          AppBarActionWidget(),
        ],
      ),
      body: const Center(child: Text("Dashboard Screen")),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () => _showBottomBar(context),
        child: const Icon(Icons.list),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomBarWidget(),
    );
  }
}
