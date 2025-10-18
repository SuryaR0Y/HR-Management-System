import 'package:hrmware/features/news_and_tips/domain/entities/tips.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tips_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
// ignore: must_be_immutable
class TipsModel extends Tips {
  TipsModel(
      {super.id,
      super.organizationId,
      super.createdBy,
      super.tipsId,
      super.tipsTitle,
      super.tipsDescription,
      super.status,
      super.createdAt,
      super.updatedAt,
      super.deletedAt,
      super.notification});

  factory TipsModel.fromJson(Map<String, dynamic> json) => _$TipsModelFromJson(json);
}
