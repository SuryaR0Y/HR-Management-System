import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/authentication/domain/entities/user.dart';
import 'package:hrmware/features/authentication/domain/usecases/forgot_password_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/logout_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final LogoutUsecase logoutUsecase;
  AuthBloc({required this.loginUseCase, required this.forgotPasswordUseCase, required this.logoutUsecase}) : super(AuthInitial()) {
    on<LoginEvent>(_onLoginEvent);
    on<ForgotPasswordEvent>(_onForgotPasswordEvent);
    on<LogoutEvent>(_onLogoutEvent);
  }

  Future<void> _onLoginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await loginUseCase.execute(event.email, event.password, event.deviceToken);
    result.fold((failure) => emit(AuthError(failure.message.toString())), (success) => emit(Authenticated(success)));
  }

  Future<void> _onForgotPasswordEvent(ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await forgotPasswordUseCase.execute(event.email);
    result.fold((failure) => emit(AuthError(failure.message.toString())), (success) => emit(ForgotPasswordSuccess()));
  }

  Future<void> _onLogoutEvent(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await logoutUsecase.execute(event.deviceToken);
    result.fold((failure) => emit(AuthError(failure.message.toString())), (success) => emit(LogoutSuccess()));
  }
}
