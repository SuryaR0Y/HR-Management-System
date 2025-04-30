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
  @override
  List<Object?> get props => [message];
}

class PunchInOutSuccess extends AttendanceState {
  final String message;
  const PunchInOutSuccess(this.message);
  @override
  List<Object?> get props => [message];
}

class AttendanceDetails extends AttendanceState {
  final UserAttendance attendance;
  const AttendanceDetails(this.attendance);
  @override
  List<Object?> get props => [attendance];
}

class AllUserLoading extends AttendanceState {}

class AllUserLoaded extends AttendanceState {
  final Map<String, dynamic> allUsers;

  const AllUserLoaded(this.allUsers);
  @override
  List<Object?> get props => [allUsers];
}

class AllUserError extends AttendanceState {
  final String message;
  const AllUserError(this.message);
  @override
  List<Object?> get props => [message];
}

class SaveEodError extends AttendanceState {
  final String message;
  const SaveEodError(this.message);
  @override
  List<Object?> get props => [message];
}

class SaveEodLoading extends AttendanceState {}

class SaveEodSuccess extends AttendanceState {}
