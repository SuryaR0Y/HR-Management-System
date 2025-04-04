import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/authentication/domain/entities/user.dart';
import 'package:hrmware/features/authentication/domain/usecases/forgot_password_usecase.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  AuthBloc({
    required this.loginUseCase,
    required this.forgotPasswordUseCase,
  }) : super(AuthInitial()) {
    on<LoginEvent>(_onLoginEvent);
    on<ForgotPasswordEvent>(_onForgotPasswordEvent);
  }

  Future<void> _onLoginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await loginUseCase.execute(event.email, event.password);

    result.fold(
      (failure) => emit(AuthError(failure.toString())),
      (success) => emit(Authenticated(success)),
    );
  }

  Future<void> _onForgotPasswordEvent(
      ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await forgotPasswordUseCase.execute(event.email);
    print(result);
    result.fold(
      (failure) => emit(AuthError(failure.toString())),
      (success) => emit(ForgotPasswordSuccess()),
    );
  }
}
