import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:hrmware/features/organization/domain/repositories/organization_repository.dart';

class HolidayListUseCase {
  final OrganizationRepository repository;

  HolidayListUseCase(this.repository);

  Future<Either<Failure, List<Holiday>>> execute(int itemNo, int pageNo) {
    return repository.getHolidayList(itemNo, pageNo);
  }
}
