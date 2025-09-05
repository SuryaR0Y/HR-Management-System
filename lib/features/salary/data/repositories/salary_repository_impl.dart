import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/data/datasources/salary_remote_datasources.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:hrmware/features/salary/domain/repositories/salary_repository.dart';

class SalaryRepositoryImpl implements SalaryRepository {
  final SalaryRemoteDatasources _salaryRemoteDatasources;
  SalaryRepositoryImpl(this._salaryRemoteDatasources);

  @override
  Future<Either<Failure, List<SalaryDetails>>> getSalary(int pageKey) async {
    try {
      final salary = await _salaryRemoteDatasources.getSalary(pageKey);
      return Right(salary);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
