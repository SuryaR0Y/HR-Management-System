import 'package:equatable/equatable.dart';

// UserAttendance Entity
class UserAttendance extends Equatable {
  final Attendance? attendance;
  final String? time;
  final Timings? timings;
  final Map<String, String>? assignedBy;
  final EodTaskTypes? eodTaskTypes;
  final List<AllTaskDetails>? allTaskDetails;

  const UserAttendance({
    this.attendance,
    this.time,
    this.timings,
    this.assignedBy,
    this.eodTaskTypes,
    this.allTaskDetails,
  });

  @override
  List<Object?> get props =>
      [attendance, time, timings, assignedBy, eodTaskTypes, allTaskDetails];
}

// Attendance Entity
class Attendance extends Equatable {
  final int? id;
  final String? organizationId;
  final String? attendanceId;
  final String? employeeId;
  final String? inTime;
  final String? outTime;
  final String? inComment;
  final String? outComment;
  final String? date;
  final String? punchOutDate;
  final String? inIp;
  final String? outIp;
  final String? geoLocation;
  final bool punchInStatus;
  final bool punchOutStatus;
  final String? createdAt;
  final String? updatedAt;
  final int? lastUpdatedBy;
  final int? createdBy;
  final int? timeSheetEdited;

  const Attendance({
    this.id,
    this.organizationId,
    this.attendanceId,
    this.employeeId,
    this.inTime,
    this.outTime,
    this.inComment,
    this.outComment,
    this.date,
    this.punchOutDate,
    this.inIp,
    this.outIp,
    this.geoLocation,
    required this.punchInStatus,
    required this.punchOutStatus,
    this.createdAt,
    this.updatedAt,
    this.lastUpdatedBy,
    this.createdBy,
    this.timeSheetEdited,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      id: json['id'] as int?,
      organizationId: json['organization_id'] as String?,
      attendanceId: json['attendance_id'] as String?,
      employeeId: json['employee_id'] as String?,
      inTime: json['_in'] as String?,
      outTime: json['out'] as String?,
      inComment: json['in_comment'] as String?,
      outComment: json['out_comment'] as String?,
      date: json['date'] as String?,
      punchOutDate: json['punch_out_date'] as String?,
      inIp: json['in_ip'] as String?,
      outIp: json['out_ip'] as String?,
      geoLocation: json['geo_location'] as String?,
      punchInStatus: json['punch_in_status'],
      punchOutStatus: json['punch_out_status'],
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      lastUpdatedBy: json['last_updated_by'] as int?,
      createdBy: json['created_by'] as int?,
      timeSheetEdited: json['timesheet_edited'] as int?,
    );
  }

  @override
  List<Object?> get props => [
        id,
        organizationId,
        attendanceId,
        employeeId,
        inTime,
        outTime,
        inComment,
        outComment,
        date,
        punchOutDate,
        inIp,
        outIp,
        geoLocation,
        punchInStatus,
        punchOutStatus,
        createdAt,
        updatedAt,
        lastUpdatedBy,
        createdBy,
        timeSheetEdited,
      ];
}

// Timings Entity
class Timings extends Equatable {
  final String? inTime;
  final String? outTime;
  final String? date;
  final String? punchOutDate;

  const Timings({this.inTime, this.outTime, this.date, this.punchOutDate});

  factory Timings.fromJson(Map<String, dynamic> json) {
    return Timings(
      inTime: json['in_time'] as String?,
      outTime: json['out_time'] as String?,
      date: json['date'] as String?,
      punchOutDate: json['punch_out_date'] as String?,
    );
  }

  @override
  List<Object?> get props => [inTime, outTime, date, punchOutDate];
}

// EodTaskTypes Entity
class EodTaskTypes extends Equatable {
  final String? started;
  final String? inProgress;
  final String? completed;

  const EodTaskTypes({this.started, this.inProgress, this.completed});

  factory EodTaskTypes.fromJson(Map<String, dynamic> json) {
    return EodTaskTypes(
      started: json['0'] as String?,
      inProgress: json['1'] as String?,
      completed: json['2'] as String?,
    );
  }

  @override
  List<Object?> get props => [started, inProgress, completed];
}

// AllTaskDetails Entity
class AllTaskDetails extends Equatable {
  final String? id;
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

  const AllTaskDetails({
    this.id,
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
  });

  factory AllTaskDetails.fromJson(Map<String, dynamic> json) {
    return AllTaskDetails(
      id: json['id'] as String?,
      organizationId: json['organization_id'] as String?,
      employeeId: json['employee_id'] as String?,
      attendanceId: json['attendance_id'] as String?,
      title: json['title'] as String?,
      assignedBy: json['assigned_by'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      taskStartTime: json['task_start_time'] as String?,
      taskEndTime: json['task_end_time'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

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
      ];
}
