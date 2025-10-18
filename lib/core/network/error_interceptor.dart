// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';

class ErrorHandlingInterceptor extends Interceptor {
  final TokenManager tokenManager;
  ErrorHandlingInterceptor(this.tokenManager);
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;
    if (err.type == DioExceptionType.connectionTimeout) {
      print('Connection timeout');
    } else if (statusCode == 400) {
      final customError = DioException(
        requestOptions: err.requestOptions,
        error: err.error,
        response: err.response,
        type: err.type,
        message: err.response?.data?['message'] ?? 'Bad request',
      );

      return handler.reject(customError);
    } else if (statusCode == 401) {
      tokenManager.updateAccessToken();
      return handler.next(err);
    } else if (statusCode == 403) {
      // await tokenManager.deleteToken();
      // router.refresh();
      print('Forbidden');
      final customError = DioException(
        requestOptions: err.requestOptions,
        error: err.error,
        response: err.response,
        type: err.type,
        message: err.response?.data?['message'] ?? 'Bad request',
      );
      return handler.reject(customError);
    } else if (statusCode == 500) {
      print('Server error');
    } else {
      print('Unhandled error: ${err.message}');
    }

    handler.reject(err);
  }
}
