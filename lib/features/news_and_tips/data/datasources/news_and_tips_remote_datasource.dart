import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/news_and_tips/data/models/news_details_model.dart';
import 'package:hrmware/features/news_and_tips/data/models/news_model.dart';
import 'package:hrmware/features/news_and_tips/data/models/tips_details_model.dart';
import 'package:hrmware/features/news_and_tips/data/models/tips_model.dart';

abstract class NewsAndTipsRemoteDatasource {
  Future<List<NewsModel>> getNewsList(int pageKey);
  Future<List<TipsModel>> getTipsList(int pageKey);
  Future<NewsDetailsModel> getNewsDetails(String newsId);
  Future<TipsDetailsModel> getTipsDetails(String tipsId);
}

class NewsAndTipsRemoteDatasourceImpl implements NewsAndTipsRemoteDatasource {
  final DioClient client;
  final _pageSize = 10;

  NewsAndTipsRemoteDatasourceImpl({required this.client});

  @override
  Future<List<NewsModel>> getNewsList(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.news, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['news_data'];
        return List.from(result.map((item) => NewsModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<TipsModel>> getTipsList(int pageKey) async {
    try {
      final response = await client.dio.get(AppEndpoints.tips, queryParameters: {'items_per_page': _pageSize, 'page': pageKey});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['tips_data'];
        return List.from(result.map((item) => TipsModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<NewsDetailsModel> getNewsDetails(String newsId) async {
    try {
      final response = await client.dio.get('${AppEndpoints.news}/$newsId');

      if (response.statusCode == 200) {
        final dynamic result = response.data['data']['news_details'];
        return NewsDetailsModel.fromJson(result);
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<TipsDetailsModel> getTipsDetails(String tipsId) async {
    try {
      final response = await client.dio.get('${AppEndpoints.tips}/$tipsId');

      if (response.statusCode == 200) {
        final dynamic result = response.data['data']['tips_details'];
        return TipsDetailsModel.fromJson(result);
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
