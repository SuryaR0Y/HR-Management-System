import 'package:equatable/equatable.dart';

class Tasks extends Equatable {
  final int? id;
  final String? organizationId;
  final String? employeeId;
  final String? attendanceId;
  final String? title;
  final String? assignedBy;
  final String? description;
  final String? status;
  final String? taskStartTime;
  final String? taskEndTime;
  final String? createdAt;
  final String? updatedAt;
  final String? taskDuration;

  const Tasks(
      {this.id,
      this.organizationId,
      this.employeeId,
      this.attendanceId,
      this.title,
      this.assignedBy,
      this.description,
      this.status,
      this.taskStartTime,
      this.taskEndTime,
      this.createdAt,
      this.updatedAt,
      this.taskDuration});

  @override
  List<Object?> get props => [
        id,
        organizationId,
        employeeId,
        attendanceId,
        title,
        assignedBy,
        description,
        status,
        taskStartTime,
        taskEndTime,
        createdAt,
        updatedAt,
        taskDuration
      ];
}
