import 'package:hrmware/features/organization/domain/entities/policy.dart';

class PolicyModel extends Policy {
  const PolicyModel({
    required super.id,
    required super.policyId,
    required super.name,
    required super.organizationId,
    required super.policyDescription,
    required super.files,
    required super.status,
    required super.department,
    required super.createdBy,
    required super.notification,
    required super.updatedAt,
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    return PolicyModel(
      id: json['id'],
      policyId: json['policy_id'],
      name: json['name'],
      organizationId: json['organization_id'],
      policyDescription: json['policy_description'],
      files: json['files'],
      status: json['status'],
      department: json['department'].cast<String>(),
      createdBy: json['created_by'],
      notification: json['notification'],
      updatedAt: json['updated_at'],
    );
  }
}
