import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:hrmware/features/dashboard/domain/entities/tips.dart';

abstract class DashboardRepository {
  Future<Either<Failure, List<News>>> getNews();
  Future<Either<Failure, List<Tips>>> getTips();
}
