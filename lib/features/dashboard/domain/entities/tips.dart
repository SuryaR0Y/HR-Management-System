import 'package:equatable/equatable.dart';

class Tips extends Equatable {
  final int? id;
  final String? createdBy;
  final String? organizationId;
  final String? tipsId;
  final String? tipsTitle;
  final String? tipsDescription;
  final int? status;
  final String? createdAt;
  final String? updatedAt;
  final int? notification;

  const Tips(
      {this.id,
      this.createdBy,
      this.organizationId,
      this.tipsId,
      this.tipsTitle,
      this.tipsDescription,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.notification});

  @override
  List<Object?> get props => [
        id,
        createdBy,
        organizationId,
        tipsId,
        tipsTitle,
        tipsDescription,
        status,
        createdAt,
        updatedAt,
        notification
      ];
}
