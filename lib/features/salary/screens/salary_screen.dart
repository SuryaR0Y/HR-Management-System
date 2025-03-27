import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/color_palette.dart';

class SalaryScreen extends StatelessWidget {
  const SalaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
        child: Text(
      "Salary Screen",
      style: TextStyle(color: ColorPalette.appBlack),
    ));
  }
}
