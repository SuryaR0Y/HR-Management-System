import 'package:equatable/equatable.dart';

class Notifications extends Equatable {
  final int? id;
  final String? notificationId;
  final String? organizationId;
  final String? employeeId;
  final String? entity;
  final String? entityId;
  final String? notificationTitle;
  final String? notificationText;
  final int? read;
  final String? createdAt;
  final String? updatedAt;
  final String? formattedDate;
  final String? formattedTime;

  const Notifications(
      {this.id,
      this.notificationId,
      this.organizationId,
      this.employeeId,
      this.entity,
      this.entityId,
      this.notificationTitle,
      this.notificationText,
      this.read,
      this.createdAt,
      this.updatedAt,
      this.formattedDate,
      this.formattedTime});

  @override
  List<Object?> get props => [
        id,
        notificationId,
        organizationId,
        employeeId,
        entity,
        entityId,
        notificationTitle,
        notificationText,
        read,
        createdAt,
        updatedAt,
        formattedDate,
        formattedTime
      ];
}
