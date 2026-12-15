import 'package:dio/dio.dart';
import 'package:new_c21_online/models/articles_response.dart';
import 'package:new_c21_online/models/sources_response.dart';

class ApiClient {
  late Dio dio = Dio()..options = BaseOptions(baseUrl: baseUrl);

  String baseUrl = "https://newsapi.org";
  String apiKey = "2c58c6392813448996cbedf8b2cd9b2e";

  Future<SourcesResponse> getSources(String category) async {
    var response = await dio.get(
      "/v2/top-headlines/sources",
      queryParameters: {"category": category},
      options: Options(headers: {"Authorization": apiKey}),
    );
    return SourcesResponse.fromJson(response.data);
  }

  Future<ArticlesResponse> getArticles(String sourceId) async {
    var response = await dio.get(
      "/v2/top-headlines",
      queryParameters: {"sources": sourceId},
      options: Options(headers: {"Authorization": apiKey}),
    );
    return ArticlesResponse.fromJson(response.data);
  }
}
