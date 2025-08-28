import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';

class NewsListUsecase {
  final NewsAndTipsRepository repository;

  NewsListUsecase(this.repository);

  Future<Either<Failure, List<News>>> execute(int pageKey) {
    return repository.getNewsList(pageKey);
  }
}
