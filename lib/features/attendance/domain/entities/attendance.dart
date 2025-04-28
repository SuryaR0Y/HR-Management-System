import 'package:equatable/equatable.dart';

class Attendance extends Equatable {
  final int? id;
  final String? organizationId;
  final String? attendanceId;
  final String? employeeId;
  final String? inComment;
  final String? outComment;
  final String? inIp;
  final String? outIp;
  final String? geoLocation;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? lastUpdatedBy;
  final int? createdBy;
  final int? timeSheetEdited;
  final bool? punchInStatus;
  final bool? punchOutStatus;

  const Attendance({
    this.id,
    this.organizationId,
    this.attendanceId,
    this.employeeId,
    this.inComment,
    this.outComment,
    this.inIp,
    this.outIp,
    this.geoLocation,
    this.createdAt,
    this.updatedAt,
    this.lastUpdatedBy,
    this.createdBy,
    this.timeSheetEdited,
    this.punchInStatus,
    this.punchOutStatus,
  });

  @override
  List<Object?> get props => [
        id,
        organizationId,
        attendanceId,
        employeeId,
        inComment,
        outComment,
        inIp,
        outIp,
        geoLocation,
        createdAt,
        updatedAt,
        lastUpdatedBy,
        createdBy,
        timeSheetEdited,
        punchInStatus,
        punchOutStatus,
      ];
}
