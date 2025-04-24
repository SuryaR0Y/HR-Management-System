import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class NotificationCountUseCase {
  final DashboardRepository _dashboardRepository;
  NotificationCountUseCase(this._dashboardRepository);

  Future<Either<Failure, int>> execute() {
    return _dashboardRepository.getNotificationCount();
  }
}
