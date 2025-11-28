import 'package:hrmware/features/expense/domain/entities/expense_list.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_list_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseListModel extends ExpenseList {
  ExpenseListModel({
    super.id,
    super.expenseAttachmentUrl,
    super.type,
    super.description,
    super.date,
    super.attachment,
    super.status,
    super.amount,
    super.createdAt,
    super.updatedAt,
    super.expenseId,
  });

  factory ExpenseListModel.fromJson(Map<String, dynamic> json) => _$ExpenseListModelFromJson(json);
}
