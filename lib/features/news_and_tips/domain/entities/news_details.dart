import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class NewsDetails extends Equatable {
  int? id;
  String? createdBy;
  String? organizationId;
  String? newsId;
  String? newsTitle;
  String? newsDescription;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? notification;
  String? designation;

  NewsDetails(
      {this.id,
      this.createdBy,
      this.organizationId,
      this.newsId,
      this.newsTitle,
      this.newsDescription,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.notification,
      this.designation});

  @override
  List<Object?> get props =>
      [id, organizationId, createdBy, newsId, newsTitle, newsDescription, status, createdAt, updatedAt, deletedAt, notification, designation];
}
