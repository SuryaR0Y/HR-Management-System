import 'package:hrmware/features/dashboard/domain/entities/tips.dart';
import 'package:json_annotation/json_annotation.dart';
part 'tips_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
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
    super.designation,
  });

  factory TipsModel.fromJson(Map<String, dynamic> json) => _$TipsModelFromJson(json);
}
