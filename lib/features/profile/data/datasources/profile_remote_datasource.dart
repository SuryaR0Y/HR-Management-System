import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/features/profile/data/models/employee_profile_details_model.dart';
import 'package:hrmware/features/profile/data/models/profile_edit_data_model.dart';

abstract class ProfileRemoteDatasource {
  Future<Unit> changePassword(String currentPassword, newPassword, confirmPassword);
  Future<Unit> getHrSupport();
  Future<EmployeeProfileDetailsModel> getProfileDetails();
  Future<void> editProfile(ProfileEditDataModel profileEdit);
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final DioClient client;
  final TokenManager tokenManager;

  ProfileRemoteDatasourceImpl({required this.client, required this.tokenManager});

  @override
  Future<Unit> changePassword(String currentPassword, newPassword, confirmPassword) async {
    try {
      final response = await client.dio.put(
        AppEndpoints.changePassword,
        data: {'current_password': currentPassword, 'new_password': newPassword, 'confirm_password': confirmPassword},
      );

      if (response.statusCode == 200) {
        return unit;
      } else {
        throw const ServerFailure(StringConstants.passwordResetFailed);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<Unit> getHrSupport() async {
    try {
      final response = await client.dio.post(AppEndpoints.hrSupport);

      if (response.statusCode == 200) {
        return unit;
      } else {
        throw const ServerFailure(StringConstants.hrSupportRequestFailed);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<EmployeeProfileDetailsModel> getProfileDetails() async {
    try {
      final response = await client.dio.get(AppEndpoints.profileDetails);

      if (response.statusCode == 200) {
        final Map<String, dynamic> result = response.data['data']['experience_details'];
        return EmployeeProfileDetailsModel.fromJson(result);
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> editProfile(ProfileEditDataModel profileEdit) async {
    try {
      final response = await client.dio.put(AppEndpoints.editProfile, data: profileEdit.toJson());
      if (response.statusCode == 200) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    }
  }
}
