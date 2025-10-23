import 'package:hrmware/features/leaves/domain/entities/apply_leaves.dart';
import 'package:json_annotation/json_annotation.dart';

part 'apply_leaves_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ApplyLeavesModel extends ApplyLeaves {
  ApplyLeavesModel({
    required super.employeeId,
    required super.startDate,
    required super.endDate,
    required super.leaveType,
    required super.halfDay,
    required super.medicalCertificateRequired,
    required super.reason,
    super.medicalCertificate,
  });

  factory ApplyLeavesModel.fromJson(Map<String, dynamic> json) => _$ApplyLeavesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyLeavesModelToJson(this);
}
