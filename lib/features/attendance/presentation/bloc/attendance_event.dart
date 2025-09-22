part of 'attendance_bloc.dart';

@immutable
sealed class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object> get props => [];
}

class PunchInOutEvent extends AttendanceEvent {
  final String comment;
  final bool isPunchIn;

  const PunchInOutEvent(this.comment, this.isPunchIn);

  @override
  List<Object> get props => [comment, isPunchIn];
}

class GetAttendanceDetailsEvent extends AttendanceEvent {}

class GetAllUsersEvent extends AttendanceEvent {}

class GetTimeSheetEvent extends AttendanceEvent {
  final int month;
  final int year;
  const GetTimeSheetEvent(this.month, this.year);
}

class SaveEodTaskEvent extends AttendanceEvent {
  final EodTaskModel task;
  const SaveEodTaskEvent(this.task);
}

class GetTaskListEvent extends AttendanceEvent {
  final String attendanceId;
  const GetTaskListEvent(this.attendanceId);
}

class DeleteTaskEvent extends AttendanceEvent {
  final String attendanceId;
  final int taskId;
  const DeleteTaskEvent(this.attendanceId, this.taskId);
}
