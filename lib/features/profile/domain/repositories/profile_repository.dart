import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';

abstract class ProfileRepository {
  Future<Either<Failure, bool>> changePassword(String currentPassword, newPassword, confirmPassword);
  Future<Either<Failure, bool>> getHrSupport();
}
