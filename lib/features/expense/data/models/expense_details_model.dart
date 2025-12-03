import 'package:hrmware/features/expense/data/models/expense_list_model.dart';
import 'package:hrmware/features/expense/domain/entities/expense_details.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseDetailsModel extends ExpenseDetails {
  ExpenseDetailsModel({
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
    super.currencySymbol,
    required super.expenseList,
  });

  factory ExpenseDetailsModel.fromJson(Map<String, dynamic> json) => _$ExpenseDetailsModelFromJson(json);
}
