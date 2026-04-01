import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:hrmware/features/profile/data/models/document_add_data_model.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';
import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:hrmware/features/profile/domain/entities/employee_profile_details.dart';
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

  @override
  Future<Either<Failure, EmployeeProfileDetails>> getProfileDetails() async {
    try {
      final EmployeeProfileDetails profileDetails = await _profileRemoteDatasource.getProfileDetails();

      return Right(profileDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> editProfile(ProfileEditDataModel profileEdit) async {
    try {
      await _profileRemoteDatasource.editProfile(profileEdit);
      return const Right(null);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Documents>>> geDocuments(int pageKey) async {
    try {
      final List<Documents> documents = await _profileRemoteDatasource.getDocuments(pageKey);

      return Right(documents);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> documentAdd(DocumentAddDataModel documentAdd) async {
    try {
      await _profileRemoteDatasource.documentAdd(documentAdd);
      return const Right(null);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
