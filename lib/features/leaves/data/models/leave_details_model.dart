import 'package:hrmware/features/leaves/domain/entities/leave_details.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class LeaveDetailsModel extends LeaveDetails {
  LeaveDetailsModel({
    super.leaveId,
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
    super.applicationStatus,
    super.leaveDeletedAt,
    super.leaveCreatedAt,
    super.leaveUpdatedAt,
    super.employeeDatabaseId,
    super.branchId,
    super.joiningDate,
    super.probationEndDate,
    super.confirmationDate,
    super.createdBy,
    super.organizationEmployeeId,
    super.designationId,
    super.departmentId,
    super.employeeStatus,
    super.employeeDeletedAt,
    super.employeeCreatedAt,
    super.employeeUpdatedAt,
    super.notification,
    super.tracker,
    super.eodStatusEnable,
    super.userId,
    super.userStatus,
    super.userDeletedAt,
    super.userCreatedAt,
    super.userUpdatedAt,
    super.firstName,
    super.lastName,
    super.email,
    super.department,
    super.designation,
    super.days,
  });

  factory LeaveDetailsModel.fromJson(Map<String, dynamic> json) => _$LeaveDetailsModelFromJson(json);
}
