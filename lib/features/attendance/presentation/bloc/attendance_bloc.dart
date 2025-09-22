import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/domain/entities/tasks.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';
import 'package:hrmware/features/attendance/domain/entities/user_attendance.dart';
import 'package:hrmware/features/attendance/domain/usecases/all_user_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/attendance_details_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/delete_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/get_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/punch_inout_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/save_eod_task_usecase.dart';
import 'package:hrmware/features/attendance/domain/usecases/time_sheet_usecase.dart';
import 'package:meta/meta.dart';
part 'attendance_event.dart';
part 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final PunchInoutUseCase punchInoutUseCase;
  final AttendanceDetailsUseCase attendanceDetailsUseCase;
  final AllUserUseCase allUserUseCase;
  final SaveEodTaskUseCase saveEodTaskUseCase;
  final GetTaskUseCase getTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final TimeSheetUsecase timeSheetUsecase;

  AttendanceBloc({
    required this.punchInoutUseCase,
    required this.attendanceDetailsUseCase,
    required this.allUserUseCase,
    required this.saveEodTaskUseCase,
    required this.getTaskUseCase,
    required this.deleteTaskUseCase,
    required this.timeSheetUsecase,
  }) : super(const AttendanceState()) {
    on<PunchInOutEvent>(_onPunchInOutEvent);
    on<GetAttendanceDetailsEvent>(_onGetAttendanceDetailsEvent);
    on<GetAllUsersEvent>(_onGetAllUsers);
    on<SaveEodTaskEvent>(_onSaveEodTaskEvent);
    on<GetTaskListEvent>(_onGetTaskListEvent);
    on<DeleteTaskEvent>(_onDeleteTaskEvent);
    on<GetTimeSheetEvent>(_onGetTimeSheetEvent);
  }

  Future<void> _onPunchInOutEvent(
    PunchInOutEvent event,
    Emitter<AttendanceState> emit,
  ) async {
    final result = await punchInoutUseCase.execute(event.comment, event.isPunchIn);

    result.fold(
      (failure) {
        emit(AttendanceError(failure.message.toString()));
      },
      (success) {
        emit(PunchInOutSuccess(event.isPunchIn ? StringConstants.punchInSuccess : StringConstants.punchOutSuccess));
        add(GetAttendanceDetailsEvent());
      },
    );
  }

  Future<void> _onGetAttendanceDetailsEvent(GetAttendanceDetailsEvent event, Emitter<AttendanceState> emit) async {
    emit(AttendanceLoading());
    final result = await attendanceDetailsUseCase.execute();
    result.fold((failure) => emit(AttendanceError(failure.message.toString())), (success) => emit(AttendanceDetails(success)));
  }

  Future<void> _onGetAllUsers(GetAllUsersEvent event, Emitter<AttendanceState> emit) async {
    emit(AllUserLoading());
    final result = await allUserUseCase.execute();
    result.fold((failure) => emit(AttendanceError(failure.message.toString())), (success) {
      emit(AllUserLoaded(success));
    });
  }

  Future<void> _onGetTimeSheetEvent(GetTimeSheetEvent event, Emitter<AttendanceState> emit) async {
    emit(TimeSheetLoading());
    final result = await timeSheetUsecase.execute(event.month, event.year);

    result.fold((failure) {
      emit(AttendanceError(failure.message.toString()));
    }, (success) {
      emit(TimeSheetLoaded(success));
    });
  }

  Future<void> _onSaveEodTaskEvent(SaveEodTaskEvent event, Emitter<AttendanceState> emit) async {
    final String attendanceId = event.task.attendanceId;
    emit(SaveEodLoading());
    final result = await saveEodTaskUseCase.execute(event.task);
    result.fold(
      (failure) => emit(AttendanceError(failure.message)),
      (success) {
        emit(SaveEodSuccess());
        add(GetTaskListEvent(attendanceId));
      },
    );
  }

  Future<void> _onGetTaskListEvent(GetTaskListEvent event, Emitter<AttendanceState> emit) async {
    final result = await getTaskUseCase.execute(event.attendanceId);
    result.fold(
      (failure) => emit(AttendanceError(failure.message)),
      (success) => emit(TaskListLoaded(success)),
    );
  }

  Future<void> _onDeleteTaskEvent(DeleteTaskEvent event, Emitter<AttendanceState> emit) async {
    final attendanceId = event.attendanceId;
    final taskId = event.taskId;

    final result = await deleteTaskUseCase.execute(attendanceId, taskId);
    result.fold((failure) => emit(AttendanceError(failure.message)), (success) {
      emit(TaskDeleted());
      add(GetTaskListEvent(attendanceId));
    });
  }
}
