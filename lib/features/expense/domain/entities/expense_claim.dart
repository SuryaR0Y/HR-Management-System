import 'package:hrmware/features/expense/data/models/expense_claim_data_model.dart';

class ExpenseClaim {
  String? employeeId;
  List<ExpenseClaimDataModel>? employeeReimbursements;

  ExpenseClaim({this.employeeId, this.employeeReimbursements});
}
