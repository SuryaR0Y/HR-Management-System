import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/authentication/data/datasources/remote/auth_remote_datasource.dart';
import 'package:hrmware/features/authentication/domain/entities/user.dart';
import 'package:hrmware/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  AuthRepositoryImpl(this._authRemoteDataSource);

  @override
  Future<Either<Failure, User>> login(String email, String password, String deviceToken) async {
    try {
      final user = await _authRemoteDataSource.login(email, password, deviceToken);
      return Right(user);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, bool>> forgotPassword(String email) async {
    try {
      await _authRemoteDataSource.forgotPassword(email);
      return const Right(true);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }

  @override
  Future<Either<Failure, void>> logout(String deviceToken) async {
    try {
      final response = await _authRemoteDataSource.logout(deviceToken);
      return Right(response);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }
}
