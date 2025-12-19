part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

// LOGIN EVENT
class LoginEvent extends AuthEvent {
  final String email;
  final String password;
  final String deviceToken;
  const LoginEvent({required this.email, required this.password, required this.deviceToken});
  @override
  List<Object> get props => [email, password, deviceToken];
}

class LogoutEvent extends AuthEvent {
  final String deviceToken;
  const LogoutEvent({required this.deviceToken});
  @override
  List<Object> get props => [deviceToken];
}

class ForgotPasswordEvent extends AuthEvent {
  final String email;
  const ForgotPasswordEvent({required this.email});
  @override
  List<Object> get props => [email];
}
