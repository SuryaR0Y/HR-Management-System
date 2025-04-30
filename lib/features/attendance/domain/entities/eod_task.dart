class EodTask {
  final String eodTaskTitle;
  final String eodTaskDesc;
  final String eodTaskAssignedBy;
  final int eodTaskStatus;
  final String taskStartTime;
  final String taskEndTime;
  final String attendanceId;
  final String organizationId;
  final String employeeId;

  EodTask({
    required this.eodTaskTitle,
    required this.eodTaskDesc,
    required this.eodTaskAssignedBy,
    required this.eodTaskStatus,
    required this.taskStartTime,
    required this.taskEndTime,
    required this.attendanceId,
    required this.organizationId,
    required this.employeeId,
  });
}
