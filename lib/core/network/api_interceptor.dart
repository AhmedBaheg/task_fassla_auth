import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    if (kDebugMode) {
      debugPrint('==================== [DIO REQUEST] ====================');
      debugPrint('URL: ${options.method} ${options.uri}');
      debugPrint('Headers: ${options.headers}');
      if (options.data != null) {
        debugPrint('Body: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        debugPrint('Query Parameters: ${options.queryParameters}');
      }
      debugPrint('======================================================');
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('==================== [DIO RESPONSE] ====================');
      debugPrint(
        'Status Code: ${response.statusCode} | URL: ${response.requestOptions.uri}',
      );
      debugPrint('Response Data: ${response.data}');
      debugPrint('=======================================================');
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('==================== [DIO ERROR] ====================');
      debugPrint(
        'Status Code: ${err.response?.statusCode} | URL: ${err.requestOptions.uri}',
      );
      debugPrint('Error Message: ${err.message}');
      if (err.response?.data != null) {
        debugPrint('Error Data: ${err.response?.data}');
      }
      debugPrint('====================================================');
    }

    super.onError(err, handler);
  }
}
