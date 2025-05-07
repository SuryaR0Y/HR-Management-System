import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/dashboard/data/models/news_model.dart';
import 'package:hrmware/features/dashboard/data/models/notification_model.dart';
import 'package:hrmware/features/dashboard/data/models/tips_model.dart';
import 'package:hrmware/features/dashboard/data/models/user_info_model.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';

abstract class DashboardRemoteDatasources {
  Future<List<NewsModel>> getNews();
  Future<List<TipsModel>> getTips();
  Future<int> getNotificationCount();
  Future<List<Notifications>> getNotification(int pageKey);
  Future<void> markAllRead();
  Future<UserInfoModel> getUserInfo();
}

class DashboardRemoteDatasourcesImpl extends DashboardRemoteDatasources {
  final DioClient client;
  final _pageSize = 5;
  DashboardRemoteDatasourcesImpl({required this.client});
  @override
  Future<List<NewsModel>> getNews() async {
    try {
      final response = await client.dio.get(
        AppEndpoints.news,
        queryParameters: {"items_per_page": _pageSize, "page": 1},
      );
      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['news_data'];
        return List.from(result.map((item) => NewsModel.fromJson(item)));
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<TipsModel>> getTips() async {
    try {
      final response = await client.dio.get(
        AppEndpoints.tips,
        queryParameters: {"items_per_page": _pageSize, "page": 1},
      );
      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['tips_data'];
        return List.from(result.map((item) => TipsModel.fromJson(item)));
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<Notifications>> getNotification(int pageKey) async {
    try {
      final response = await client.dio.get(
        AppEndpoints.notification,
        queryParameters: {"items_per_page": _pageSize, "page": pageKey},
      );
      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['notification_data'];
        return List.from(
            result.map((item) => NotificationModel.fromJson(item)));
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<int> getNotificationCount() async {
    try {
      final response = await client.dio.get(AppEndpoints.notificationCount);
      if (response.statusCode == 200) {
        return response.data['data']['unread_notifications_count'];
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> markAllRead() async {
    try {
      final response = await client.dio.post(AppEndpoints.markAllRead);
      if (response.statusCode == 200) {
        return;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<UserInfoModel> getUserInfo() async {
    try {
      final response = await client.dio.get(AppEndpoints.userInfo);
      return UserInfoModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
