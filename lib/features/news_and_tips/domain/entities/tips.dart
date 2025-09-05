import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class Tips extends Equatable {
  int? id;
  String? createdBy;
  String? organizationId;
  String? tipsId;
  String? tipsTitle;
  String? tipsDescription;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? notification;
  String? designation;

  Tips(
      {this.id,
      this.createdBy,
      this.organizationId,
      this.tipsId,
      this.tipsTitle,
      this.tipsDescription,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.notification,
      this.designation});

  @override
  List<Object?> get props =>
      [id, organizationId, createdBy, tipsId, tipsTitle, tipsDescription, status, createdAt, updatedAt, notification, designation];
}
