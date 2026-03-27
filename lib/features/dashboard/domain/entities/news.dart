import 'package:equatable/equatable.dart';

class News extends Equatable {
  final int? id;
  final String? createdBy;
  final String? organizationId;
  final String? newsId;
  final String? newsImage;
  final String? newsTitle;
  final String? newsDescription;
  final int? status;
  final String? createdAt;
  final String? updatedAt;
  final int? notification;
  final String? designation;

  const News({
    this.id,
    this.createdBy,
    this.organizationId,
    this.newsId,
    this.newsImage,
    this.newsTitle,
    this.newsDescription,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.notification,
    this.designation,
  });

  @override
  List<Object?> get props => [
    id,
    createdBy,
    organizationId,
    newsId,
    newsTitle,
    newsDescription,
    status,
    createdAt,
    updatedAt,
    notification,
    designation,
  ];
}
