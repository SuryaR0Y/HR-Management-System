import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/data/models/document_add_data_model.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class DocumentAddUsecase {
  final ProfileRepository _profileRepository;
  DocumentAddUsecase(this._profileRepository);

  Future<Either<Failure, void>> execute(DocumentAddDataModel documentAdd) {
    return _profileRepository.documentAdd(documentAdd);
  }
}
