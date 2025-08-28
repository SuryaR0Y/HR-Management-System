import 'package:hrmware/features/profile/domain/entities/change_password.dart';
import 'package:json_annotation/json_annotation.dart';
part 'change_password_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ChangePasswordModel extends ChangePassword {
  const ChangePasswordModel({
    required super.currentPassword,
    required super.newPassword,
    required super.confirmPassword,
  });

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) => _$ChangePasswordModelFromJson(json);
}
