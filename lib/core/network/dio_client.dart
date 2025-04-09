import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';

class DioClient {
  final Dio dio;
  final TokenManager tokenManager;
  DioClient(this.tokenManager)
      : dio = Dio(BaseOptions(
          baseUrl: AppEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        )) {
    //Debug Interceptor
    dio.interceptors.add(LogInterceptor());

    //Logging Interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final String? token = await tokenManager.token;
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }
}
