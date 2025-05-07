import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/data/datasources/dashboard_remote_datasources.dart';
import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/entities/tips.dart';
import 'package:hrmware/features/dashboard/domain/entities/user_info.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDatasources _dashboardRemoteDatasources;
  DashboardRepositoryImpl(this._dashboardRemoteDatasources);
  @override
  Future<Either<Failure, List<News>>> getNews() async {
    try {
      final news = await _dashboardRemoteDatasources.getNews();
      return Right(news);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Tips>>> getTips() async {
    try {
      final tips = await _dashboardRemoteDatasources.getTips();
      return Right(tips);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Notifications>>> getNotification(
      int pageKey) async {
    try {
      final notification =
          await _dashboardRemoteDatasources.getNotification(pageKey);
      return Right(notification);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getNotificationCount() async {
    try {
      final count = await _dashboardRemoteDatasources.getNotificationCount();
      return Right(count);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAllRead() async {
    try {
      await _dashboardRemoteDatasources.getNotificationCount();
      return const Right(null);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, UserInfo>> getUserInfo() async {
    try {
      final userInfo = await _dashboardRemoteDatasources.getUserInfo();
      return Right(userInfo);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
