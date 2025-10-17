import 'package:hrmware/features/news_and_tips/domain/entities/news_details.dart';
import 'package:json_annotation/json_annotation.dart';

part 'news_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
// ignore: must_be_immutable
class NewsDetailsModel extends NewsDetails {
  NewsDetailsModel(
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
      super.notification,
      super.designation});

  factory NewsDetailsModel.fromJson(Map<String, dynamic> json) => _$NewsDetailsModelFromJson(json);
}
