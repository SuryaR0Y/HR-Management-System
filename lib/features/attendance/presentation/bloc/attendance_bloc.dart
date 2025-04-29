import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/domain/usecases/attendance_details_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/punch_inout_usecase.dart';
import 'package:meta/meta.dart';
part 'attendance_event.dart';
part 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final PunchInoutUseCase punchInoutUseCase;
  final AttendanceDetailsUseCase attendanceDetailsUseCase;
  AttendanceBloc(
      {required this.punchInoutUseCase, required this.attendanceDetailsUseCase})
      : super(const AttendanceState()) {
    on<PunchInOutEvent>(_onPunchInOutEvent);
    on<GetAttendanceDetailsEvent>(_onGetAttendanceDetailsEvent);
  }

  Future<void> _onPunchInOutEvent(
    PunchInOutEvent event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(PunchInOutProgress());
    final result = await punchInoutUseCase.execute(
      event.inComment,
      event.outComment,
    );

    result.fold(
      (failure) {
        emit(AttendanceError(failure.message.toString()));
      },
      (success) {
        emit(const PunchInOutSuccess('Punch In SuccessFully.'));
        add(GetAttendanceDetailsEvent());
      },
    );
  }

  Future<void> _onGetAttendanceDetailsEvent(
      GetAttendanceDetailsEvent event, Emitter<AttendanceState> emit) async {
    final result = await attendanceDetailsUseCase.execute();

    result.fold(
      (failure) => emit(AttendanceError(failure.message.toString())),
      (success) => emit(AttendanceDetails(attendance: success)),
    );
  }
}
