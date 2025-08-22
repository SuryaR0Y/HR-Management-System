import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class GetHrSupportUsecase {
  final ProfileRepository repository;

  GetHrSupportUsecase(this.repository);

  Future<Either<Failure, bool>> execute() {
    return repository.getHrSupport();
  }
}
