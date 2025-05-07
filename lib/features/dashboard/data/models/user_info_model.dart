import 'package:hrmware/features/dashboard/domain/entities/user_info.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_info_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserInfoModel extends UserInfo {
  UserInfoModel({
    super.organizationEmployeeId,
    super.designation,
    super.departments,
    super.email,
    super.name,
    required super.skillsList,
    super.profileImage,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);
}
