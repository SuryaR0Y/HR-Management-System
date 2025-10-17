import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news_details.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips_details.dart';

abstract class NewsAndTipsRepository {
  Future<Either<Failure, List<News>>> getNewsList(int pageKey);
  Future<Either<Failure, List<Tips>>> getTipsList(int pageKey);
  Future<Either<Failure, NewsDetails>> getNewsDetails(String newsId);
  Future<Either<Failure, TipsDetails>> getTipsDetails(String tipsId);
}
