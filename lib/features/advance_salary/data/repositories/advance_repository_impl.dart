import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/advance_salary/data/datasources/advance_remote_datasource.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance_details.dart';
import 'package:hrmware/features/advance_salary/domain/repositories/advance_repository.dart';

class AdvanceRepositoryImpl implements AdvanceRepository {
  final AdvanceRemoteDatasource _advanceRemoteDatasource;
  AdvanceRepositoryImpl(this._advanceRemoteDatasource);

  @override
  Future<Either<Failure, List<Advance>>> getAdvance(int pageKey) async {
    try {
      final List<Advance> advance = await _advanceRemoteDatasource.getAdvance(pageKey);

      return Right(advance);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, AdvanceDetails>> getAdvanceDetails(String requestId) async {
    try {
      final AdvanceDetails advanceDetails = await _advanceRemoteDatasource.getAdvanceDetails(requestId);

      return Right(advanceDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> advanceRequest(AdvanceRequestModel advanceRequest) async {
    try {
      await _advanceRemoteDatasource.advanceRequest(advanceRequest);
      return const Right(null);
    } on DioException catch (err) {
      return Left(ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong));
    }
  }
}
