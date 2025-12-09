part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class ChangePasswordEvent extends ProfileEvent {
  final String currentPassword;
  final String newPassword;
  final String confirmPassword;

  const ChangePasswordEvent({required this.currentPassword, required this.newPassword, required this.confirmPassword});
  @override
  List<Object> get props => [currentPassword, newPassword, confirmPassword];
}

class FetchProfileDetailsEvent extends ProfileEvent {
  const FetchProfileDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetHrSupportEvent extends ProfileEvent {}

class EditProfileEvent extends ProfileEvent {
  final ProfileEditDataModel profileEdit;
  const EditProfileEvent(this.profileEdit);
}
