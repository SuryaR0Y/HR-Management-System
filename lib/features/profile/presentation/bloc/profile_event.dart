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

class FetchDocumentsEvent extends ProfileEvent {
  final int pageKey;
  final bool refresh;

  const FetchDocumentsEvent({required this.pageKey, this.refresh = false});

  @override
  List<Object> get props => [pageKey, refresh];
}

class GetHrSupportEvent extends ProfileEvent {}

class EditProfileEvent extends ProfileEvent {
  final ProfileEditDataModel profileEdit;
  const EditProfileEvent(this.profileEdit);
}

class DocumentAddEvent extends ProfileEvent {
  final DocumentAddDataModel documentAdd;
  const DocumentAddEvent(this.documentAdd);
}
