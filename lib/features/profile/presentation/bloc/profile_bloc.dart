import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hrmware/features/profile/data/models/document_add_data_model.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';
import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:hrmware/features/profile/domain/entities/employee_profile_details.dart';
import 'package:hrmware/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/document_add_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/edit_profile_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_documents_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_hr_support_usecase.dart';
import 'package:hrmware/features/profile/domain/usecases/get_profile_details_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ChangePasswordUsecase changePasswordUsecase;
  final GetHrSupportUsecase getHrSupportUsecase;
  final GetProfileDetailsUsecase getProfileDetailsUsecase;
  final EditProfileUsecase editProfileUsecase;
  final GetDocumentsUsecase getDocumentsUsecase;
  final DocumentAddUsecase documentAddUsecase;

  ProfileBloc({
    required this.changePasswordUsecase,
    required this.getHrSupportUsecase,
    required this.getProfileDetailsUsecase,
    required this.editProfileUsecase,
    required this.getDocumentsUsecase,
    required this.documentAddUsecase,
  }) : super(ProfileInitial()) {
    on<ChangePasswordEvent>(_onForgotPasswordEvent);
    on<GetHrSupportEvent>(_getHrSupport);
    on<FetchProfileDetailsEvent>(_onFetchProfileDetailsEvent);
    on<EditProfileEvent>(_editProfile);
    on<FetchDocumentsEvent>(_onFetchDocumentsEvent);
    on<DocumentAddEvent>(_onDocumentAddEvent);
  }

  Future<void> _onForgotPasswordEvent(ChangePasswordEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileInitial());

    final result = await changePasswordUsecase.execute(event.currentPassword, event.newPassword, event.confirmPassword);
    result.fold((failure) => emit(ProfileError(failure.toString())), (success) => emit(ChangePasswordSuccess()));
  }

  Future<void> _getHrSupport(GetHrSupportEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileInitial());

    final result = await getHrSupportUsecase.execute();
    result.fold((failure) => emit(ProfileError(failure.toString())), (success) => emit(GetHrSupportSuccess()));
  }

  Future<void> _onFetchProfileDetailsEvent(FetchProfileDetailsEvent event, Emitter emit) async {
    try {
      emit(ProfileDetailsLoading());
      final result = await getProfileDetailsUsecase.execute();

      result.fold((failure) => emit(ProfileError(failure.message)), (success) {
        emit(ProfileDetailsLoaded(items: success));
      });
    } on DioException catch (err) {
      emit(ProfileError(err.response?.data['error_message']));
    } catch (err) {
      emit(ProfileError(err.toString()));
    }
  }

  Future<void> _editProfile(EditProfileEvent event, Emitter<ProfileState> emit) async {
    emit(EditProfileLoading());
    final result = await editProfileUsecase.execute(event.profileEdit);
    result.fold((failure) => emit(ProfileError(failure.message)), (success) {
      emit(EditProfileSuccess());
    });
  }

  Future<void> _onFetchDocumentsEvent(FetchDocumentsEvent event, Emitter<ProfileState> emit) async {
    try {
      if (event.pageKey == 1) {
        emit(DocumentsLoading());
      }

      final result = await getDocumentsUsecase.execute(event.pageKey);
      result.fold((failure) => emit(ProfileError(failure.message)), (newItems) {
        final isLastPage = newItems.length < 10;
        emit(DocumentsLoadedSuccess(items: newItems, isLastPage: isLastPage, pageKey: event.pageKey));
      });
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onDocumentAddEvent(DocumentAddEvent event, Emitter<ProfileState> emit) async {
    emit(DocumentAddLoading());
    final result = await documentAddUsecase.execute(event.documentAdd);
    result.fold((failure) => emit(ProfileError(failure.message)), (success) {
      emit(DocumentAddSuccess());
    });
  }
}
