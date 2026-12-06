import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/constant/app_constant.dart';
import 'package:injectable/injectable.dart';

import 'api_interceptor.dart';

@lazySingleton
class DioClient {
  final Dio _dio;

  DioClient(ApiInterceptor apiInterceptor)
      : _dio = Dio(
          BaseOptions(
            baseUrl: AppConstant.baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 15),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        )..interceptors.add(apiInterceptor);

  Dio get dio => _dio;

  Future<Response> post({
    required String endpoint,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    final response = await _dio.post(
      endpoint,
      data: data,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    );

    return response;
  }
}
