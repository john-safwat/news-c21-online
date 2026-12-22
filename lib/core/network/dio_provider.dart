import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:new_c21_online/core/network/api_key_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

Dio provideDio() {
  return Dio()
    ..options = BaseOptions(baseUrl: "https://newsapi.org")
    ..interceptors.add(ApiKeyInterceptor())
    ..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        maxWidth: 120,
        enabled: kDebugMode,
      ),
    );
}
