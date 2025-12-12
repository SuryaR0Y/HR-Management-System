import 'package:hrmware/features/advance_salary/domain/entities/advance_request.dart';
import 'package:json_annotation/json_annotation.dart';
part 'advance_request_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AdvanceRequestModel extends AdvanceRequest {
  AdvanceRequestModel({
    super.amount,
    super.employeeId,
    super.returnType,
    super.repaymentPlan,
    super.installments,
    super.firstDeductionMonth,
    super.disbursementDate,
    super.reason,
    super.attachment,
  });

  factory AdvanceRequestModel.fromJson(Map<String, dynamic> json) => _$AdvanceRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$AdvanceRequestModelToJson(this);
}
