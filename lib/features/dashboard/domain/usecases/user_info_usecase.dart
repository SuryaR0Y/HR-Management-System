import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/user_info.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class UserInfoUseCase {
  final DashboardRepository _dashboardRepository;
  UserInfoUseCase(this._dashboardRepository);

  Future<Either<Failure, UserInfo>> execute() {
    return _dashboardRepository.getUserInfo();
  }
}
