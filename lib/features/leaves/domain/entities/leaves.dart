import 'package:equatable/equatable.dart';

class Leaves extends Equatable {
  final int? id;
  final String? organizationId;
  final String? leaveApplicationId;
  final String? employeeId;
  final String? authorizedBy;
  final int? halfDay;
  final String? startDate;
  final String? endDate;
  final String? leaveType;
  final String? reason;
  final String? adminComment;
  final int? paymentType;
  final String? medicalCertificateRequired;
  final String? medicalCertificate;
  final int? status;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  const Leaves(
      {this.id,
      this.organizationId,
      this.leaveApplicationId,
      this.employeeId,
      this.authorizedBy,
      this.halfDay,
      this.startDate,
      this.endDate,
      this.leaveType,
      this.reason,
      this.adminComment,
      this.paymentType,
      this.medicalCertificateRequired,
      this.medicalCertificate,
      this.status,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  @override
  List<Object?> get props => [
        id,
        organizationId,
        leaveApplicationId,
        employeeId,
        authorizedBy,
        halfDay,
        startDate,
        endDate,
        leaveType,
        reason,
        adminComment,
        paymentType,
        medicalCertificateRequired,
        medicalCertificate,
        status,
        deletedAt,
        createdAt,
        updatedAt
      ];
}
