import 'package:flutter/material.dart';

class AdvanceSalaryRequest extends StatefulWidget {
  const AdvanceSalaryRequest({super.key});

  @override
  State<AdvanceSalaryRequest> createState() => _AdvanceSalaryRequestState();
}

class _AdvanceSalaryRequestState extends State<AdvanceSalaryRequest> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Advance Salary Request')),
    );
  }
}
