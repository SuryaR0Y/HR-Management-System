import 'package:dio/dio.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/network/error_interceptor.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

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
    dio.interceptors.add(
      TalkerDioLogger(
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printResponseMessage: true,
        ),
      ),
    );
    //Set Header Interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        String? token = await tokenManager.token;

        if (token != null) {
          //checking token expiry
          final isTokenExpired = JwtDecoder.isExpired(token);

          if (isTokenExpired) {
            //if token is expired then requesting for a new token before making api request
            await tokenManager.updateAccessToken();
            token = await tokenManager.token;
          }
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
    // Handle Error
    dio.interceptors.add(ErrorHandlingInterceptor(tokenManager));
  }
}
