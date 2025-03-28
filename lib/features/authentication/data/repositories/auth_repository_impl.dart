import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/authentication/data/datasources/remote_data_source.dart';
import 'package:hrmware/features/authentication/domain/entities/login_entity.dart';
import 'package:hrmware/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl(this.authRemoteDataSource);
  @override
  Future<Either<Failure, LoginEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(user);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
