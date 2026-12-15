import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiKeyInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    var apiKey = dotenv.get("API_KEY");
    options.headers["Authorization"] = apiKey;
    super.onRequest(options, handler);
  }
}
