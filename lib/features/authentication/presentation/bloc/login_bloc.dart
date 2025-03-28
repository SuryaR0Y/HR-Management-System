import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/authentication/domain/entities/login_entity.dart';
import 'package:hrmware/features/authentication/domain/usecases/login_usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  LoginBloc({required this.loginUseCase}) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading());

    final result =
        await loginUseCase(email: event.email, password: event.password);

    result.fold(
      (failure) => emit(LoginFailure(failure.toString())),
      (loginEntity) => emit(LoginSuccess(loginEntity)),
    );
  }
}
