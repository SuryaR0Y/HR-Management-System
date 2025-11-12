import 'package:flutter/material.dart';

class AdvanceSalaryHistory extends StatefulWidget {
  const AdvanceSalaryHistory({super.key});

  @override
  State<AdvanceSalaryHistory> createState() => _AdvanceSalaryHistoryState();
}

class _AdvanceSalaryHistoryState extends State<AdvanceSalaryHistory> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Advance Salary History')),
    );
  }
}
