import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';

class SalaryScreen extends StatelessWidget {
  const SalaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
      "Salary Screen",
      style: TextStyle(color: context.colorScheme.primary),
    ));
  }
}
