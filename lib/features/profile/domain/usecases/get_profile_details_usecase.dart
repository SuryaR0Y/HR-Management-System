import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/profile/domain/entities/employee_profile_details.dart';
import 'package:hrmware/features/profile/domain/repositories/profile_repository.dart';

class GetProfileDetailsUsecase {
  final ProfileRepository repository;

  GetProfileDetailsUsecase(this.repository);

  Future<Either<Failure, EmployeeProfileDetails>> execute() {
    return repository.getProfileDetails();
  }
}
