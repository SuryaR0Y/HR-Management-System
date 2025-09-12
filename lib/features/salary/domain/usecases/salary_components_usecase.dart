import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:hrmware/features/salary/domain/repositories/salary_repository.dart';

class SalaryComponentsUsecase {
  final SalaryRepository _salaryRepository;
  SalaryComponentsUsecase(this._salaryRepository);

  Future<Either<Failure, List<SalaryComponents>>> execute(String salaryDetailsId) {
    return _salaryRepository.getSalaryComponents(salaryDetailsId);
  }
}
