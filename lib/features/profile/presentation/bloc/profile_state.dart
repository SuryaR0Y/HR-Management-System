part of 'profile_bloc.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileDetailsLoading extends ProfileState {}

class EditProfileLoading extends ProfileState {}

class DocumentsLoading extends ProfileState {}

class EditProfileSuccess extends ProfileState {}

class DocumentsLoadedSuccess extends ProfileState {
  final List<Documents> items;
  final bool isLastPage;
  final int pageKey;

  const DocumentsLoadedSuccess({required this.items, required this.isLastPage, required this.pageKey});

  @override
  List<Object> get props => [items, isLastPage, pageKey];
}

class DocumentAddLoading extends ProfileState {}

class DocumentAddSuccess extends ProfileState {}

class ProfileError extends ProfileState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object> get props => [message];
}

class ProfileDetailsLoaded extends ProfileState {
  final EmployeeProfileDetails items;

  const ProfileDetailsLoaded({required this.items});

  @override
  List<Object> get props => [items];
}

class ChangePasswordSuccess extends ProfileState {}

class GetHrSupportSuccess extends ProfileState {}
