import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/domain/repositories/salary_repository.dart';

class SalaryDetailsUsecase {
  final SalaryRepository _salaryRepository;
  SalaryDetailsUsecase(this._salaryRepository);

  Future<Either<Failure, List<SalaryDetails>>> execute(int pageKey) {
    return _salaryRepository.getSalary(pageKey);
  }
}
