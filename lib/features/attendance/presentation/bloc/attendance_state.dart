part of 'attendance_bloc.dart';

@immutable
class AttendanceState extends Equatable {
  final bool isFront;

  const AttendanceState({this.isFront = true});

  AttendanceState copyWith({bool? isFront}) {
    return AttendanceState(isFront: isFront ?? this.isFront);
  }

  @override
  List<Object?> get props => [isFront];
}
