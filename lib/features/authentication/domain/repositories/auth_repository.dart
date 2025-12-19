import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/authentication/domain/entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password, String deviceToken);
  Future<Either<Failure, bool>> forgotPassword(String email);
  Future<Either<Failure, void>> logout(String deviceToken);
}
