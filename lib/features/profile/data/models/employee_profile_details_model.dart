import 'package:hrmware/features/profile/domain/entities/employee_profile_details.dart';
import 'package:json_annotation/json_annotation.dart';
part 'employee_profile_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EmployeeProfileDetailsModel extends EmployeeProfileDetails {
  EmployeeProfileDetailsModel({
    required super.employeeId,
    required super.organizationId,
    required super.profilePicture,
    required super.createdBy,
    required super.dateOfBirth,
    required super.fatherName,
    required super.sex,
    required super.nationality,
    required super.bloodGroup,
    required super.religion,
    required super.marital,
    required super.mobileNumber,
    required super.panNo,
    required super.skills,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.addressLineOne,
    required super.addressLineTwo,
    required super.city,
    required super.state,
    required super.pincode,
    required super.country,
  });

  factory EmployeeProfileDetailsModel.fromJson(Map<String, dynamic> json) => _$EmployeeProfileDetailsModelFromJson(json);
}
