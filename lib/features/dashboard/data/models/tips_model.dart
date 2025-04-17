import 'package:hrmware/features/dashboard/domain/entities/tips.dart';

class TipsModel extends Tips {
  const TipsModel({
    super.id,
    super.createdBy,
    super.organizationId,
    super.tipsId,
    super.tipsTitle,
    super.tipsDescription,
    super.status,
    super.createdAt,
    super.updatedAt,
    super.notification,
  });

  factory TipsModel.fromJson(Map<String, dynamic> json) {
    return TipsModel(
      id: json['id'],
      createdBy: json['created_by'],
      organizationId: json['organization_id'],
      tipsId: json['tips_id'],
      tipsTitle: json['tips_title'],
      tipsDescription: json['tips_description'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      notification: json['notification'],
    );
  }
}
