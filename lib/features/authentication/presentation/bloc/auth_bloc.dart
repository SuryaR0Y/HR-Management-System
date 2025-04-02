import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/validator/validator.dart';
import 'package:hrmware/features/authentication/domain/entities/user.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_user.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUser loginUser;
  AuthBloc({required this.loginUser}) : super(AuthInitial()) {
    on<LoginEvent>(_onLoginEvent);
    on<ForgotPasswordEvent>(_onForgotPasswordEvent);
  }

  Future<void> _onLoginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    // Checking User Credential
    final bool isValidCredential = Validators.validateEmail(event.email) &&
        Validators.validatePassword(event.password);

    if (!isValidCredential) {
      emit(const AuthError(StringConstants.invalidCredential));
    } else {
      emit(AuthLoading());

      final result = await loginUser(
          LoginParams(email: event.email, password: event.password));

      result.fold(
        (failure) => emit(AuthError(failure.toString())),
        (user) => emit(Authenticated(user)),
      );
    }
  }

  Future<void> _onForgotPasswordEvent(
      ForgotPasswordEvent event, Emitter<AuthState> emit) async {}
}
