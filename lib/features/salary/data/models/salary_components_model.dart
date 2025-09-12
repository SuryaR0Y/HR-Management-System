import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:json_annotation/json_annotation.dart';
part 'salary_components_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SalaryComponentsModel extends SalaryComponents {
  SalaryComponentsModel({
    super.name,
    super.salaryConfigId,
    super.salaryInformationId,
    super.mode,
    super.type,
    super.percent,
    super.excludedFromLeaveDeduction,
    super.amount,
  });

  factory SalaryComponentsModel.fromJson(Map<String, dynamic> json) => _$SalaryComponentsModelFromJson(json);
}
