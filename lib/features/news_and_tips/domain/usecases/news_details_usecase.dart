import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news_details.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';

class NewsDetailsUsecase {
  final NewsAndTipsRepository repository;

  NewsDetailsUsecase(this.repository);

  Future<Either<Failure, NewsDetails>> execute(String newsId) {
    return repository.getNewsDetails(newsId);
  }
}
