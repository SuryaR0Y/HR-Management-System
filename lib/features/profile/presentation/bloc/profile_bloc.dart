import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_hr_support_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ChangePasswordUsecase changePasswordUsecase;
  final GetHrSupportUsecase getHrSupportUsecase;

  ProfileBloc({required this.changePasswordUsecase, required this.getHrSupportUsecase}) : super(ProfileInitial()) {
    on<ChangePasswordEvent>(_onForgotPasswordEvent);
    on<GetHrSupportEvent>(_getHrSupport);
  }

  Future<void> _onForgotPasswordEvent(ChangePasswordEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileInitial());

    final result = await changePasswordUsecase.execute(event.currentPassword, event.newPassword, event.confirmPassword);
    result.fold(
      (failure) => emit(ProfileError(failure.toString())),
      (success) => emit(ChangePasswordSuccess()),
    );
  }

  Future<void> _getHrSupport(GetHrSupportEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileInitial());

    final result = await getHrSupportUsecase.execute();
    result.fold(
      (failure) => emit(ProfileError(failure.toString())),
      (success) => emit(GetHrSupportSuccess()),
    );
  }
}
