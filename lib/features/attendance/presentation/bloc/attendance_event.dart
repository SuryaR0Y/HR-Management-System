part of 'attendance_bloc.dart';

@immutable
sealed class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object> get props => [];
}

class PunchInOutEvent extends AttendanceEvent {
  final String inComment;
  final String outComment;

  const PunchInOutEvent(this.inComment, this.outComment);

  @override
  List<Object> get props => [inComment, outComment];
}

class GetAttendanceDetailsEvent extends AttendanceEvent {}
