import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class ReadAllNotificationUseCase {
  final DashboardRepository _dashboardRepository;

  ReadAllNotificationUseCase(this._dashboardRepository);

  Future<Either<Failure, String>> execute() {
    return _dashboardRepository.readAllNotification();
  }
}
