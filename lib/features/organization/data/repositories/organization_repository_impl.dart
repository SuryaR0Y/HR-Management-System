import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/data/datasources/remote/organization_remote_datasource.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/domain/repositories/organization_repository.dart';

class OrganizationRepositoryImpl implements OrganizationRepository {
  final OrganizationRemoteDatasource _organizationRemoteDatasource;
  OrganizationRepositoryImpl(this._organizationRemoteDatasource);

  @override
  Future<Either<Failure, List<Policy>>> getTermsCondition(
      int itemNo, int pageNo) async {
    try {
      final List<Policy> policy =
          await _organizationRemoteDatasource.getTermsCondition(itemNo, pageNo);

      return Right(policy);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
