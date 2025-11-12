import 'package:flutter/material.dart';

class ExpenseClaim extends StatefulWidget {
  const ExpenseClaim({super.key});

  @override
  State<ExpenseClaim> createState() => _ExpenseClaimState();
}

class _ExpenseClaimState extends State<ExpenseClaim> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Expense Claim')),
    );
  }
}
