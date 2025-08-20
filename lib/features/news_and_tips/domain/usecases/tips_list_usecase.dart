import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';

class TipsListUsecase {
  final NewsAndTipsRepository repository;

  TipsListUsecase(this.repository);

  Future<Either<Failure, List<Tips>>> execute(int pageKey) {
    return repository.getTipsList(pageKey);
  }
}
