import 'package:equatable/equatable.dart';

class Policy extends Equatable {
  final int id;
  final String policyId;
  final String name;
  final String organizationId;
  final String? policyDescription;
  final String? files;
  final String status;
  final List<String> department;
  final String createdBy;
  final bool? notification;
  final String? updatedAt;

  const Policy({
    required this.id,
    required this.policyId,
    required this.name,
    required this.organizationId,
    this.policyDescription,
    this.files,
    required this.status,
    required this.department,
    required this.createdBy,
    this.notification,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id];
}
