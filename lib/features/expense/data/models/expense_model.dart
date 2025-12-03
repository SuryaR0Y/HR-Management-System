import 'package:hrmware/features/expense/domain/entities/expense.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseModel extends Expense {
  ExpenseModel({
    super.reimbursementDetailsUuid,
    super.expenseId,
    super.employeeId,
    super.organizationId,
    super.salaryDetailsId,
    super.reimburseAmount,
    super.amountApproved,
    super.amount,
    super.date,
    super.expenseAttachment,
    super.description,
    super.status,
    super.createdBy,
    super.approvedBy,
    super.approvedAt,
    super.createdAt,
    super.updatedAt,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) => _$ExpenseModelFromJson(json);
}
