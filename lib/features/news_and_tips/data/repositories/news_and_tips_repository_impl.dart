import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/data/datasources/news_and_tips_remote_datasource.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news_details.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips_details.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';

class NewsAndTipsRepositoryImpl implements NewsAndTipsRepository {
  final NewsAndTipsRemoteDatasource _newsAndTipsRemoteDatasource;
  NewsAndTipsRepositoryImpl(this._newsAndTipsRemoteDatasource);

  @override
  Future<Either<Failure, List<News>>> getNewsList(int pageKey) async {
    try {
      final List<News> news = await _newsAndTipsRemoteDatasource.getNewsList(pageKey);

      return Right(news);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Tips>>> getTipsList(int pageKey) async {
    try {
      final List<Tips> tips = await _newsAndTipsRemoteDatasource.getTipsList(pageKey);

      return Right(tips);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, NewsDetails>> getNewsDetails(String newsId) async {
    try {
      final NewsDetails newsDetails = await _newsAndTipsRemoteDatasource.getNewsDetails(newsId);

      return Right(newsDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }

  @override
  Future<Either<Failure, TipsDetails>> getTipsDetails(String tipsId) async {
    try {
      final TipsDetails tipsDetails = await _newsAndTipsRemoteDatasource.getTipsDetails(tipsId);

      return Right(tipsDetails);
    } catch (err) {
      return Left(ServerFailure(err.toString()));
    }
  }
}
