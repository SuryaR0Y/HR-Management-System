import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/data/datasources/organization_remote_datasource.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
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

  @override
  Future<Either<Failure, List<Holiday>>> getHolidayList(
      int itemNo, int pageNo) async {
    try {
      final List<Holiday> holiday =
          await _organizationRemoteDatasource.getHolidayList(itemNo, pageNo);

      return Right(holiday);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
