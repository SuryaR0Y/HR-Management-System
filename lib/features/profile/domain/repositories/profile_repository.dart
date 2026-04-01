import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/data/models/document_add_data_model.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';
import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:hrmware/features/profile/domain/entities/employee_profile_details.dart';

abstract class ProfileRepository {
  Future<Either<Failure, bool>> changePassword(String currentPassword, newPassword, confirmPassword);
  Future<Either<Failure, bool>> getHrSupport();
  Future<Either<Failure, EmployeeProfileDetails>> getProfileDetails();
  Future<Either<Failure, void>> editProfile(ProfileEditDataModel profileEdit);
  Future<Either<Failure, List<Documents>>> geDocuments(int pageKey);
  Future<Either<Failure, void>> documentAdd(DocumentAddDataModel documentAdd);
}
