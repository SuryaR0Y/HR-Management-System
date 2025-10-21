import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:json_annotation/json_annotation.dart';
part 'policy_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PolicyModel extends Policy {
  const PolicyModel({
    required super.id,
    required super.policyId,
    required super.name,
    required super.organizationId,
    super.policyDescription,
    super.files,
    required super.status,
    required super.department,
    super.createdBy,
    super.notification,
    super.updatedAt,
    super.fileUrl,
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) => _$PolicyModelFromJson(json);
}
