import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/location/location_service.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/success/success.dart';
import 'package:hrmware/features/attendance/data/models/user_attendance_model.dart';

abstract class AttendanceRemoteDatasource {
  Future<SuccessMessage> punchInOut(String inComment, String outComment);
  Future<UserAttendanceModel> getAttendanceDetails();
}

class AttendanceRemoteDatasourceImpl implements AttendanceRemoteDatasource {
  final DioClient client;

  AttendanceRemoteDatasourceImpl({required this.client});

  @override
  Future<SuccessMessage> punchInOut(String inComment, String outComment) async {
    final location = await LocationService.getCurrentLocation();
    if (location != null) {
      return const SuccessMessage('Success');
    } else {
      throw const PermissionFailure(
          'Please turn on your location to perform punch in');
    }
    // try {
    //   final response = await client.dio.post(
    //     AppEndpoints.attendance,
    //     data: {
    //       "in_comment": inComment,
    //       "out_comment": "",
    //       "device_location": 'hello'
    //     },
    //   );
    //   if (response.statusCode == 200) {
    //     return SuccessMessage(response.data['message']);
    //   } else {
    //     throw const ServerFailure(StringConstants.wentWrong);
    //   }
    // } on DioException catch (e) {
    //   throw ServerFailure(e.toString());
    // }
  }

  @override
  Future<UserAttendanceModel> getAttendanceDetails() async {
    try {
      final response = await client.dio.get(AppEndpoints.getAttendance);
      if (response.statusCode == 200) {
        return UserAttendanceModel.fromJson(response.data['data']);
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
