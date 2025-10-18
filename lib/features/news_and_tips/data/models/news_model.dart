import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:json_annotation/json_annotation.dart';

part 'news_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
// ignore: must_be_immutable
class NewsModel extends News {
  NewsModel(
      {super.id,
      super.organizationId,
      super.createdBy,
      super.newsId,
      super.newsTitle,
      super.newsDescription,
      super.status,
      super.createdAt,
      super.updatedAt,
      super.deletedAt,
      super.notification});

  factory NewsModel.fromJson(Map<String, dynamic> json) => _$NewsModelFromJson(json);
}
