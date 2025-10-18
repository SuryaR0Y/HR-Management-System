import 'package:hrmware/features/news_and_tips/domain/entities/tips_details.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tips_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
// ignore: must_be_immutable
class TipsDetailsModel extends TipsDetails {
  TipsDetailsModel(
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
      super.designation,
      super.notification});

  factory TipsDetailsModel.fromJson(Map<String, dynamic> json) => _$TipsDetailsModelFromJson(json);
}
