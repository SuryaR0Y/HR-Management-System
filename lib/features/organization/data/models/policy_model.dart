import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';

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
    required super.createdBy,
    super.notification,
    super.updatedAt,
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    return PolicyModel(
      id: json['id'],
      policyId: json['policy_id'],
      name: json['name'],
      organizationId: json['organization_id'],
      policyDescription:
          json['policy_description'] ?? StringConstants.noDescription,
      files: json['files'],
      status: json['status'] == 1
          ? StringConstants.active
          : StringConstants.inactive,
      department: List<String>.from(json['department']),
      createdBy: json['created_by'],
      notification: json['notification'],
      updatedAt: json['updated_at'],
    );
  }
}
