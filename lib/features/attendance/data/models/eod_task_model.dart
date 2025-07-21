import 'package:hrmware/features/attendance/domain/entities/eod_task.dart';
import 'package:json_annotation/json_annotation.dart';
part 'eod_task_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EodTaskModel extends EodTask {
  EodTaskModel(
      {required super.eodTaskTitle,
      required super.eodTaskDesc,
      required super.eodTaskAssignedBy,
      required super.eodTaskStatus,
      required super.taskStartTime,
      required super.taskEndTime,
      required super.attendanceId,
      required super.organizationId,
      required super.employeeId});

  factory EodTaskModel.fromJson(Map<String, dynamic> json) => _$EodTaskModelFromJson(json);

  Map<String, dynamic> toJson() => _$EodTaskModelToJson(this);
}
