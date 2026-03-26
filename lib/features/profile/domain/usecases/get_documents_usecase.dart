import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class GetDocumentsUsecase {
  final ProfileRepository repository;

  GetDocumentsUsecase(this.repository);

  Future<Either<Failure, List<Documents>>> execute(int pageKey) {
    return repository.geDocuments(pageKey);
  }
}
