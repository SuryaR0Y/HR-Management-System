import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class EditProfileUsecase {
  final ProfileRepository _profileRepository;
  EditProfileUsecase(this._profileRepository);

  Future<Either<Failure, void>> execute(ProfileEditDataModel profileEdit) {
    return _profileRepository.editProfile(profileEdit);
  }
}
