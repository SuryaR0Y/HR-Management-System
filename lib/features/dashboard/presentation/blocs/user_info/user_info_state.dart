part of 'user_info_bloc.dart';

sealed class UserInfoState extends Equatable {
  const UserInfoState();

  @override
  List<Object> get props => [];
}

final class UserInfoInitial extends UserInfoState {}

final class UserInfoLoading extends UserInfoState {}

final class UserInfoLoaded extends UserInfoState {
  final UserInfo userInfo;
  const UserInfoLoaded({required this.userInfo});
  @override
  List<Object> get props => [userInfo];
}

final class UserInfoError extends UserInfoState {
  final String message;
  const UserInfoError(this.message);
}
