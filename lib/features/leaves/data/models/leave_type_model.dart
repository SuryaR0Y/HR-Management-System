import 'package:hrmware/features/leaves/domain/entities/leave_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_type_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class LeaveTypeModel extends LeaveType {
  LeaveTypeModel({
    super.leaveType,
    super.leaveTypeId,
    super.organizationId,
    super.employeeId,
  });

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) => _$LeaveTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveTypeModelToJson(this);
}
