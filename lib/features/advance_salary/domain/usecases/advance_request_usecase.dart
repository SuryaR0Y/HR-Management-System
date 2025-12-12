import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/advance_salary/data/models/advance_request_model.dart';
import 'package:hrmware/features/advance_salary/domain/repositories/advance_repository.dart';

class AdvanceRequestUsecase {
  final AdvanceRepository _advanceRepository;
  AdvanceRequestUsecase(this._advanceRepository);

  Future<Either<Failure, void>> execute(AdvanceRequestModel advanceRequest) {
    return _advanceRepository.advanceRequest(advanceRequest);
  }
}
