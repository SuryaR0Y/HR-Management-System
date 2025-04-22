import 'package:hrmware/features/organization/domain/entities/holiday.dart';
import 'package:json_annotation/json_annotation.dart';

part 'holiday_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HolidayModel extends Holiday {
  const HolidayModel(
      {super.id,
      super.organizationId,
      super.holidayId,
      super.holidayName,
      super.holidayDate,
      super.createdBy,
      super.status,
      super.deletedAt,
      super.createdAt,
      super.updatedAt,
      super.holidayDay,
      required super.upcoming});

  factory HolidayModel.fromJson(Map<String, dynamic> json) =>
      _$HolidayModelFromJson(json);
}
