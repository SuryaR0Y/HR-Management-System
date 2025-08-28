import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource _profileRemoteDatasource;
  ProfileRepositoryImpl(this._profileRemoteDatasource);
  @override
  Future<Either<Failure, bool>> changePassword(String currentPassword, newPassword, confirmPassword) async {
    try {
      await _profileRemoteDatasource.changePassword(currentPassword, newPassword, confirmPassword);
      return const Right(true);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> getHrSupport() async {
    try {
      await _profileRemoteDatasource.getHrSupport();
      return const Right(true);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
