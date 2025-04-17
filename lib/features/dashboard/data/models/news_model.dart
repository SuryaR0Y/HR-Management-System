import 'package:hrmware/features/dashboard/domain/entities/news.dart';
import 'package:json_annotation/json_annotation.dart';
part 'news_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NewsModel extends News {
  const NewsModel({
    super.id,
    super.createdBy,
    super.organizationId,
    super.newsId,
    super.newsTitle,
    super.newsDescription,
    super.status,
    super.createdAt,
    super.updatedAt,
    super.notification,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);
}
