import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance.dart';
import 'package:hrmware/features/advance_salary/domain/entities/advance_details.dart';

abstract class AdvanceRepository {
  Future<Either<Failure, List<Advance>>> getAdvance(int pageKey);
  Future<Either<Failure, AdvanceDetails>> getAdvanceDetails(String requestId);
  Future<Either<Failure, void>> advanceRequest(AdvanceRequestModel advanceRequest);
}
