import 'package:hrmware/features/expense/domain/entities/expense_claim_item.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_claim_item_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseClaimItemModel extends ExpenseClaimItem {
  ExpenseClaimItemModel({
    super.reimbursementCategoryId,
    super.category,
    super.reimbursementAmount,
    super.description,
    super.date,
    super.expenseAttachment,
  });

  factory ExpenseClaimItemModel.fromJson(Map<String, dynamic> json) => _$ExpenseClaimItemModelFromJson(json);
}
