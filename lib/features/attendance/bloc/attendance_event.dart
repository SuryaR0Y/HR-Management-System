part of 'attendance_bloc.dart';

@immutable
sealed class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object> get props => [];
}

class FlipCardEvent extends AttendanceEvent {}
