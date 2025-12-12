import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:json_annotation/json_annotation.dart';
part 'advance_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AdvanceModel extends Advance {
  AdvanceModel({
    super.id,
    super.attachmentPath,
    super.userId,
    super.employeeId,
    super.organizationId,
    super.requestId,
    super.advanceRequestsUuid,
    super.amount,
    super.paidAmount,
    super.numInstallments,
    super.paidNumInstallments,
    super.firstDeductionMonth,
    super.deductionPerCycle,
    super.disbursementDate,
    super.reason,
    super.comment,
    super.approvedAt,
    super.approvedBy,
    super.createdAt,
    super.updatedAt,
    super.returnType,
    super.repaymentPlan,
    super.status,
    super.employeeFullName,
    super.organizationEmployeeId,
    super.approvedByFullName,
  });

  factory AdvanceModel.fromJson(Map<String, dynamic> json) => _$AdvanceModelFromJson(json);
}
