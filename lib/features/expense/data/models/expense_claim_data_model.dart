import 'package:hrmware/features/expense/domain/entities/expense_claim_data.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_claim_data_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseClaimDataModel extends ExpenseClaimData {
  ExpenseClaimDataModel({
    super.reimbursementCategoryId,
    super.reimburseAmount,
    super.description,
    super.expenseAttachment,
    super.date,
  });

  factory ExpenseClaimDataModel.fromJson(Map<String, dynamic> json) => _$ExpenseClaimDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseClaimDataModelToJson(this);
}
