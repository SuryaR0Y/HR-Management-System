import 'package:equatable/equatable.dart';

class Policy extends Equatable {
  final int id;
  final String policyId;
  final String name;
  final String organizationId;
  final String policyDescription;
  final String files;
  final int status;
  final List<String> department;
  final String createdBy;
  final String notification;
  final String updatedAt;

  const Policy(
      {required this.id,
      required this.policyId,
      required this.name,
      required this.organizationId,
      required this.policyDescription,
      required this.files,
      required this.status,
      required this.department,
      required this.createdBy,
      required this.notification,
      required this.updatedAt});

  @override
  List<Object?> get props => [id];
}
