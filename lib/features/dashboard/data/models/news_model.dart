import 'package:hrmware/features/dashboard/domain/entities/news.dart';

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

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      createdBy: json['created_by'],
      organizationId: json['organization_id'],
      newsId: json['news_id'],
      newsTitle: json['news_title'],
      newsDescription: json['news_description'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      notification: json['notification'],
    );
  }
}
