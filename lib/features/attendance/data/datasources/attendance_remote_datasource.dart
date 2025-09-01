import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/location/location_service.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/attendance/data/models/eod_task_model.dart';
import 'package:hrmware/features/attendance/data/models/task_model.dart';
import 'package:hrmware/features/attendance/data/models/time_sheet_model.dart';
import 'package:hrmware/features/attendance/data/models/user_attendance_model.dart';
import 'package:hrmware/features/attendance/domain/entities/time_sheet_data.dart';

abstract class AttendanceRemoteDatasource {
  Future<void> punchInOut(String comment, bool isPunchIn);
  Future<UserAttendanceModel> getAttendanceDetails();
  Future<Map<String, dynamic>> getAllUsers();
  Future<void> saveEodTask(EodTaskModel task);
  Future<List<TaskModel>> getTask(String attendanceId);
  Future<void> deleteTask(String attendanceId, int taskId);
  Future<List<TimeSheetData>> getTimeSheet(int month);
}

class AttendanceRemoteDatasourceImpl implements AttendanceRemoteDatasource {
  final DioClient client;

  AttendanceRemoteDatasourceImpl({required this.client});

  @override
  Future<void> punchInOut(String comment, bool isPunchIn) async {
    final location = await LocationService.getCurrentLocation();

    if (location != null) {
      try {
        await client.dio.post(
          AppEndpoints.attendance,
          data: {
            "in_comment": isPunchIn ? comment : '',
            "out_comment": !isPunchIn ? comment : '',
            "in_lat": isPunchIn ? location['lat'] : null,
            "in_long": isPunchIn ? location['long'] : null,
            "out_lat": !isPunchIn ? location['lat'] : null,
            "out_long": !isPunchIn ? location['long'] : null,
            "in_location": isPunchIn ? location['address'] : null,
            "out_location": !isPunchIn ? location['address'] : null,
          },
        );
        return;
      } on DioException catch (err) {
        throw ServerFailure(err.response?.data['error_message']);
      }
    } else {
      throw const PermissionFailure(StringConstants.turnOnLocation);
    }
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
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }

  @override
  Future<Map<String, dynamic>> getAllUsers() async {
    try {
      final response = await client.dio.get(AppEndpoints.getAllUser);
      if (response.statusCode == 200) {
        return response.data['data']['all_users'];
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }

  @override
  Future<void> saveEodTask(EodTaskModel task) async {
    try {
      final response = await client.dio.post(AppEndpoints.saveEodTask, data: task.toJson());
      if (response.statusCode == 201) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }

  @override
  Future<List<TaskModel>> getTask(String attendanceId) async {
    try {
      if (attendanceId.isEmpty) return [];
      final response = await client.dio.get(
        "${AppEndpoints.taskList}/$attendanceId",
      );
      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['tasks'];
        return List.from(result.map((item) => TaskModel.fromJson(item)));
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }

  @override
  Future<List<TimeSheetModel>> getTimeSheet(int month) async {
    final data = {'month': month};

    try {
      final response = await client.dio.get(AppEndpoints.timeSheet, queryParameters: data);
      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['attendance'];

        return result.map((item) => TimeSheetModel.fromJson(item)).toList();
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }

  @override
  Future<void> deleteTask(String attendanceId, int taskId) async {
    try {
      final response = await client.dio.delete("${AppEndpoints.deleteTask}/$attendanceId/$taskId");
      if (response.statusCode == 200) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }
}
