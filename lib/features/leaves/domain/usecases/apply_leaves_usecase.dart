import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/leaves/data/models/apply_leaves_model.dart';
import 'package:hrmware/features/leaves/domain/repositories/leaves_repository.dart';

class ApplyLeavesUsecase {
  final LeavesRepository _leavesRepository;
  ApplyLeavesUsecase(this._leavesRepository);

  Future<Either<Failure, void>> execute(ApplyLeavesModel leaves) {
    return _leavesRepository.applyLeaves(leaves);
  }
}
