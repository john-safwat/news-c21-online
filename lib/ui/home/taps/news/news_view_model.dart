import 'package:flutter/material.dart';
import 'package:new_c21_online/core/network/dio_provider.dart';
import 'package:new_c21_online/data/data_source/news_api_client.dart';
import 'package:new_c21_online/core/base/base_view_model.dart';
import 'package:new_c21_online/data/data_source/news_local_datasource_impl.dart';
import 'package:new_c21_online/data/data_source/news_local_datasource_impl2.dart';
import 'package:new_c21_online/data/mapper/news_mapper.dart';
import 'package:new_c21_online/domain/repo/news_repo.dart';
import 'package:new_c21_online/data/repo/news_repo_impl.dart';
import 'package:new_c21_online/domain/entity/article.dart';
import 'package:new_c21_online/domain/entity/news_category.dart';
import 'package:new_c21_online/domain/entity/source.dart';
import 'package:new_c21_online/domain/use_case/get_articles_use_case.dart';
import 'package:new_c21_online/domain/use_case/get_sources_use_case.dart';

class NewsViewModel extends BaseViewModel {


  NewsRepo repo = NewsRepoImpl(
    NewsApiClient(provideDio()),
    NewsMapper(),
    NewsLocalDatasourceImpl2(),
  );

  late GetArticlesUseCase getArticlesUseCase = GetArticlesUseCase(repo);
  late GetSourcesUseCase getSourcesUseCase = GetSourcesUseCase(repo);

  // data
  List<Source> sources = [];
  String? sourcesError;
  bool isSourcesLoading = false;
  List<Article> articles = [];
  String? articleError;
  bool isArticlesLoading = false;

  // logic
  Future<void> loadSources(NewsCategory category) async {
    try {
      isSourcesLoading = true;
      notifyListeners();
      var response = await getSourcesUseCase(category.id);
      sources = response;
      if (sources.isNotEmpty) {
        loadArticles(sources.first);
      }
    } catch (e) {
      sourcesError = e.toString();
    } finally {
      isSourcesLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadArticles(Source source) async {
    try {
      isArticlesLoading = true;
      notifyListeners();
      var response = await getArticlesUseCase(source.id);
      articles = response;
    } catch (e) {
      articleError = e.toString();
    } finally {
      isArticlesLoading = false;
      notifyListeners();
    }
  }
}
