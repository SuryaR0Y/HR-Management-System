import 'package:hrmware/features/attendance/domain/entities/timings.dart';
import 'package:json_annotation/json_annotation.dart';

part 'timings_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TimingsModel extends Timings {
  const TimingsModel({
    required super.inTime,
    required super.outTime,
    required super.date,
    required super.punchOutDate,
  });

  factory TimingsModel.fromJson(Map<String, dynamic> json) =>
      _$TimingsModelFromJson(json);
}
