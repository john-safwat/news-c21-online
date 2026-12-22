import 'package:dio/dio.dart';
import 'package:new_c21_online/data/models/articles_response.dart';
import 'package:new_c21_online/data/models/sources_response.dart';
import 'package:retrofit/retrofit.dart';

part 'news_api_client.g.dart';

@RestApi()
abstract class NewsApiClient {
  factory NewsApiClient(Dio dio) = _NewsApiClient;

  @GET("/v2/top-headlines/sources")
  Future<SourcesResponse> getSources(@Query("category") String category);

  @GET("/v2/top-headlines")
  Future<ArticlesResponse> getArticles(@Query("sources") String sourceId);
}
