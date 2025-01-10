import 'package:flutter/material.dart';
import 'package:hrmware/core/theme/color_palette.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/bottom_bar_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/bottom_sheet_widget.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _showBottomBar(BuildContext context) {
    showMaterialModalBottomSheet(
      context: context,
      builder: (context) => const BottomSheetWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(child: Text("Dashboard Screen")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorPalette.backgroundColor,
        shape: const CircleBorder(),
        onPressed: () => _showBottomBar(context),
        child: const Icon(Icons.list, color: ColorPalette.iconColor),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomBarWidget(),
    );
  }
}
