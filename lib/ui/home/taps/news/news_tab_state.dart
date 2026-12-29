import 'package:flutter/material.dart';
import 'package:new_c21_online/domain/entity/article.dart';
import 'package:new_c21_online/domain/entity/source.dart';

@immutable
class NewsTabState {
  final List<Source> sources;
  final String? sourcesError;
  final bool isSourcesLoading;
  final List<Article> articles;
  final String? articleError;
  final bool isArticlesLoading;

  const NewsTabState({
    this.sources = const [],
    this.sourcesError,
    this.isSourcesLoading = false,
    this.articles = const [],
    this.articleError,
    this.isArticlesLoading = false,
  });

  NewsTabState copy({
    List<Source>? sources,
    String? sourcesError,
    bool? isSourcesLoading,
    List<Article>? articles,
    String? articleError,
    bool? isArticlesLoading,
  }) {
    return NewsTabState(
      sources: sources ?? this.sources,
      sourcesError: sourcesError ?? this.sourcesError,
      isSourcesLoading: isSourcesLoading ?? this.isSourcesLoading,
      articles: articles ?? this.articles,
      articleError: articleError ?? this.articleError,
      isArticlesLoading: isArticlesLoading ?? this.isArticlesLoading,
    );
  }
}
