part of 'attendance_bloc.dart';

@immutable
class AttendanceState extends Equatable {
  const AttendanceState();

  @override
  List<Object?> get props => [];
}

class AttendanceInitialLoading extends AttendanceState {}

class AttendanceLoading extends AttendanceState {}

class AttendanceError extends AttendanceState {
  final String message;
  const AttendanceError(this.message);
}

class PunchInOutSuccess extends AttendanceState {
  final String message;
  const PunchInOutSuccess(this.message);
}

class PunchInOutProgress extends AttendanceState {}

class AttendanceDetails extends AttendanceState {
  final UserAttendance attendance;
  const AttendanceDetails({required this.attendance});
}
