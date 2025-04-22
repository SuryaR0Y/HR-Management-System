import 'package:equatable/equatable.dart';

class Holiday extends Equatable {
  final int? id;
  final String? organizationId;
  final String? holidayId;
  final String? holidayName;
  final String? holidayDate;
  final int? createdBy;
  final int? status;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? holidayDay;
  final bool upcoming;

  const Holiday(
      {this.id,
      this.organizationId,
      this.holidayId,
      this.holidayName,
      this.holidayDate,
      this.createdBy,
      this.status,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.holidayDay,
      required this.upcoming});

  @override
  List<Object?> get props => [
        id,
        organizationId,
        holidayId,
        holidayName,
        holidayDate,
        createdBy,
        status,
        deletedAt,
        createdAt,
        updatedAt,
        holidayDay,
        upcoming
      ];
}
