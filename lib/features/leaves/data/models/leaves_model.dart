import 'package:hrmware/features/leaves/domain/entities/leaves.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leaves_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class LeavesModel extends Leaves {
  const LeavesModel({
    super.id,
    super.organizationId,
    super.leaveApplicationId,
    super.employeeId,
    super.authorizedBy,
    super.halfDay,
    super.startDate,
    super.endDate,
    super.leaveType,
    super.reason,
    super.adminComment,
    super.paymentType,
    super.medicalCertificateRequired,
    super.medicalCertificate,
    super.status,
    super.deletedAt,
    super.createdAt,
    super.updatedAt,
  });

  factory LeavesModel.fromJson(Map<String, dynamic> json) => _$LeavesModelFromJson(json);
}
