import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class LoggerInterceptor extends Interceptor {
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    debugPrint("-----------------------------------");
    debugPrint(response.headers.toString());
    debugPrint("-----------------------------------");
    debugPrint(response.data.toString());
    debugPrint("-----------------------------------");
    super.onResponse(response, handler);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint("-----------------------------------");
    debugPrint(options.data.toString());
    debugPrint("-----------------------------------");
    super.onRequest(options, handler);
  }
}
