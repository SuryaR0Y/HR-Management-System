import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:json_annotation/json_annotation.dart';
part 'notification_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NotificationModel extends Notifications {
  const NotificationModel({
    super.id,
    super.notificationId,
    super.organizationId,
    super.employeeId,
    super.entity,
    super.entityId,
    super.notificationTitle,
    super.notificationText,
    super.read,
    super.createdAt,
    super.updatedAt,
    super.formattedDate,
    super.formattedTime,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}
