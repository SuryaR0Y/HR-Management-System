import 'package:hrmware/features/authentication/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.accessToken,
    required super.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      accessToken: json['access'],
      refreshToken: json['refresh'],
    );
  }
}
