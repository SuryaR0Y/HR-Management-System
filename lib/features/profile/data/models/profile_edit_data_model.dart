import 'package:hrmware/features/profile/domain/entities/profile_edit_data.dart';
import 'package:json_annotation/json_annotation.dart';
part 'profile_edit_data_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ProfileEditDataModel extends ProfileEditData {
  ProfileEditDataModel({
    required super.dateOfBirth,
    required super.mobileNumber,
    required super.panNumber,
    required super.addressLineOne,
    required super.addressLineTwo,
    required super.city,
    required super.state,
    required super.pincode,
    required super.profilePicture,
    required super.country,
    required super.sex,
    required super.marital,
  });

  factory ProfileEditDataModel.fromJson(Map<String, dynamic> json) => _$ProfileEditDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileEditDataModelToJson(this);
}
