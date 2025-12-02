import 'package:hrmware/features/expense/domain/entities/expense_categories.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_categories_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExpenseCategoriesModel extends ExpenseCategories {
  ExpenseCategoriesModel({
    super.id,
    super.createdAt,
    super.updatedAt,
    super.createdBy,
    super.createdByName,
    super.categoryName,
    super.categoryDescription,
    super.organizationId,
    super.currencySymbol,
    super.employeeId,
  });

  factory ExpenseCategoriesModel.fromJson(Map<String, dynamic> json) => _$ExpenseCategoriesModelFromJson(json);
}
