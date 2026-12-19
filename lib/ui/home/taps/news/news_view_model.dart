import 'package:flutter/material.dart';
import 'package:new_c21_online/api_client/dio_provider.dart';
import 'package:new_c21_online/api_client/news_api_client.dart';
import 'package:new_c21_online/core/base/base_view_model.dart';
import 'package:new_c21_online/models/articles_response.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:new_c21_online/models/sources_response.dart';

class NewsViewModel extends BaseViewModel {
  NewsApiClient newsApiClient = NewsApiClient(provideDio());

  // data
  List<SourceResponse> sources = [];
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
      var response = await newsApiClient.getSources(category.id);
      sources = response.sources ?? [];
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

  Future<void> loadArticles(SourceResponse source) async {
    try {
      isArticlesLoading = true;
      notifyListeners();
      var response = await newsApiClient.getArticles(source.id ?? "");
      articles = response.articles ?? [];
    } catch (e) {
      articleError = e.toString();
    } finally {
      isArticlesLoading = false;
      notifyListeners();
    }
  }
}
