import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/domain/repositories/salary_repository.dart';

class DownloadPayslipUsecase {
  final SalaryRepository _salaryRepository;
  DownloadPayslipUsecase(this._salaryRepository);

  Future<Either<Failure, void>> execute(String salaryDetailsId, fileResponseType, response) {
    return _salaryRepository.downloadPaySlip(salaryDetailsId, fileResponseType, response);
  }
}
