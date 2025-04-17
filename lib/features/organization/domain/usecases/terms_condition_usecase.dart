import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/domain/entities/policy.dart';
import 'package:hrmware/features/organization/domain/repositories/organization_repository.dart';

class TermsConditionUseCase {
  final OrganizationRepository repository;

  TermsConditionUseCase(this.repository);

  Future<Either<Failure, List<Policy>>> execute(int itemNo, int pageNo) {
    return repository.getTermsCondition(itemNo, pageNo);
  }
}
