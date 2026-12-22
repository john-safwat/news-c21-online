import 'package:new_c21_online/data/data_source/news_api_client.dart';
import 'package:new_c21_online/data/data_source/news_local_datasource.dart';
import 'package:new_c21_online/data/mapper/news_mapper.dart';
import 'package:new_c21_online/domain/repo/news_repo.dart';
import 'package:new_c21_online/domain/entity/article.dart';
import 'package:new_c21_online/domain/entity/source.dart';

class NewsRepoImpl implements NewsRepo{
  NewsApiClient apiClient;
  NewsLocalDatasource localDatasource;
  NewsMapper mapper;

  NewsRepoImpl(this.apiClient, this.mapper , this.localDatasource);

  @override
  Future<List<Source>> getSources(String categoryId) async {
    var response = await apiClient.getSources(categoryId);
    var sources = mapper.mapSourcesResponseToSources(response);
    return sources;
  }

  @override
  Future<List<Article>> getArticle(String sourceId) async {
    var response = await apiClient.getArticles(sourceId);
    await localDatasource.saveArticles(response);
    var articles = mapper.mapArticlesResponseToArticles(response);
    return articles;
  }
}
