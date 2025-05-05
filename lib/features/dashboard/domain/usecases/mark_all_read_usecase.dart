import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class MarkAllReadUseCase {
  final DashboardRepository _dashboardRepository;
  MarkAllReadUseCase(this._dashboardRepository);

  Future<Either<Failure, void>> execute() {
    return _dashboardRepository.markAllRead();
  }
}
