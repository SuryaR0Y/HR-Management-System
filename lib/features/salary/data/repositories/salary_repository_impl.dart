import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/salary/data/datasources/salary_remote_datasources.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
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

  @override
  Future<Either<Failure, List<SalaryComponents>>> getSalaryComponents(String salaryDetailsId) async {
    try {
      final List<SalaryComponents> salaryComponents = await _salaryRemoteDatasources.getSalaryComponents(salaryDetailsId);

      return Right(salaryComponents);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> downloadPaySlip(String salaryDetailsId, String fileResponseType, String response) async {
    try {
      await _salaryRemoteDatasources.downloadPaySlip(salaryDetailsId, fileResponseType, response);
      return const Right(null);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }
}
