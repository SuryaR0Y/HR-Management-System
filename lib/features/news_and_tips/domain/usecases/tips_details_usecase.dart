import 'package:dartz/dartz.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips_details.dart';
import 'package:hrmware/features/news_and_tips/domain/repositories/news_and_tips_repository.dart';

class TipsDetailsUsecase {
  final NewsAndTipsRepository repository;

  TipsDetailsUsecase(this.repository);

  Future<Either<Failure, TipsDetails>> execute(String tipsId) {
    return repository.getTipsDetails(tipsId);
  }
}
