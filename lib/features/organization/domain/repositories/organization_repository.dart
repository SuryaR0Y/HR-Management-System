import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';

abstract class OrganizationRepository {
  Future<Either<Failure, List<Policy>>> getTermsCondition(
    int itemNo,
    int pageNo,
  );

  Future<Either<Failure, List<Holiday>>> getHolidayList(int itemNo, int pageNo);
}
