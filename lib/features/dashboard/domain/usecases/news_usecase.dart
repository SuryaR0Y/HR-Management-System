import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:hrmware/features/dashboard/domain/repositories/dashboard_repository.dart';

class NewsUseCase {
  final DashboardRepository _dashboardRepository;
  NewsUseCase(this._dashboardRepository);

  Future<Either<Failure, List<News>>> execute() {
    return _dashboardRepository.getNews();
  }
}
