import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class NotificationsUseCase {
  final DashboardRepository _dashboardRepository;
  NotificationsUseCase(this._dashboardRepository);

  Future<Either<Failure, List<Notifications>>> execute(int pageKey) {
    return _dashboardRepository.getNotification(pageKey);
  }
}
