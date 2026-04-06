import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class News extends Equatable {
  int? id;
  String? createdBy;
  String? organizationId;
  String? newsId;
  String? newsTitle;
  String? newsImage;
  String? newsDescription;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? notification;

  News({
    this.id,
    this.createdBy,
    this.organizationId,
    this.newsId,
    this.newsTitle,
    this.newsImage,
    this.newsDescription,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.notification,
  });

  @override
  List<Object?> get props => [
    id,
    organizationId,
    createdBy,
    newsId,
    newsTitle,
    newsDescription,
    status,
    createdAt,
    updatedAt,
    deletedAt,
    notification,
  ];
}
