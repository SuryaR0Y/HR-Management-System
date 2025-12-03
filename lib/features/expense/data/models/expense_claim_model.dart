import 'package:hrmware/features/expense/data/models/expense_claim_data_model.dart';
import 'package:hrmware/features/expense/domain/entities/expense_claim.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_claim_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseClaimModel extends ExpenseClaim {
  ExpenseClaimModel({
    super.employeeId,
    super.employeeReimbursements,
  });

  factory ExpenseClaimModel.fromJson(Map<String, dynamic> json) => _$ExpenseClaimModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseClaimModelToJson(this);
}
