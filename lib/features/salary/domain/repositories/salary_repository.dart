import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';

abstract class SalaryRepository {
  Future<Either<Failure, List<SalaryDetails>>> getSalary(int pageKey);
  Future<Either<Failure, List<SalaryComponents>>> getSalaryComponents(String salaryDetailsId);
  Future<Either<Failure, void>> downloadPaySlip(String salaryDetailsId, String fileResponseType, String response);
}
