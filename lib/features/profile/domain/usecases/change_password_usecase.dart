import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class ChangePasswordUsecase {
  final ProfileRepository repository;

  ChangePasswordUsecase(this.repository);

  Future<Either<Failure, bool>> execute(String currentPassword, newPassword, confirmPassword) {
    return repository.changePassword(currentPassword, newPassword, confirmPassword);
  }
}
