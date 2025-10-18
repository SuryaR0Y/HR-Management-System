import 'package:equatable/equatable.dart';

class Policy extends Equatable {
  final int? id;
  final String? policyId;
  final String? name;
  final String? organizationId;
  final String? policyDescription;
  final String? files;
  final int? status;
  final List<String>? department;
  final String? createdBy;
  final bool? notification;
  final String? updatedAt;
  final String? fileUrl;

  const Policy({
    this.id,
    this.policyId,
    this.name,
    this.organizationId,
    this.policyDescription,
    this.files,
    this.status,
    this.department,
    this.createdBy,
    this.notification,
    this.updatedAt,
    this.fileUrl,
  });

  @override
  List<Object?> get props => [id];
}
