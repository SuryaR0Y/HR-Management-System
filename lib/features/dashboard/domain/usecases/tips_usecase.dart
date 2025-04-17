import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/tips.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class TipsUseCase {
  final DashboardRepository _dashboardRepository;
  TipsUseCase(this._dashboardRepository);

  Future<Either<Failure, List<Tips>>> execute() {
    return _dashboardRepository.getTips();
  }
}
