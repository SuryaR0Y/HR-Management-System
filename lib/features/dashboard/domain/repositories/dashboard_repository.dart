import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/domain/entities/tips.dart';
import 'package:hrmware/features/dashboard/domain/entities/user_info.dart';

abstract class DashboardRepository {
  Future<Either<Failure, List<News>>> getNews();
  Future<Either<Failure, List<Tips>>> getTips();
  Future<Either<Failure, int>> getNotificationCount();
  Future<Either<Failure, List<Notifications>>> getNotification(int pageKey);
  Future<Either<Failure, void>> markAllRead();
  Future<Either<Failure, UserInfo>> getUserInfo();
}
