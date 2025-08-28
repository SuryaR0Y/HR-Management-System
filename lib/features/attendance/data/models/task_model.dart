import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:json_annotation/json_annotation.dart';
part 'task_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TaskModel extends Tasks {
  const TaskModel({
    super.id,
    super.organizationId,
    super.employeeId,
    super.attendanceId,
    super.title,
    super.assignedBy,
    super.description,
    super.status,
    super.taskStartTime,
    super.taskEndTime,
    super.createdAt,
    super.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaskModelToJson(this);
}
