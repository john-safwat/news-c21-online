import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:new_c21_online/data/repo/news_repo_impl.dart';
import 'package:new_c21_online/domain/entity/news_category.dart';
import 'package:new_c21_online/domain/entity/source.dart';
import 'package:new_c21_online/domain/repo/news_repo.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab_actions.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab_state.dart';

import '../../../../core/network/dio_provider.dart';
import '../../../../data/data_source/news_api_client.dart';
import '../../../../data/data_source/news_local_datasource_impl.dart';
import '../../../../data/mapper/news_mapper.dart';
import '../../../../domain/use_case/get_articles_use_case.dart';
import '../../../../domain/use_case/get_sources_use_case.dart';

class NewsTabCubit extends Bloc<NewsTabActions, NewsTabState> {
  NewsTabCubit() : super(NewsTabState()) {
    on<GetSourcesAction>(_loadSources);
    on<GetArticlesAction>(_loadArticles);
  }

  NewsRepo repo = NewsRepoImpl(
    NewsApiClient(provideDio()),
    NewsMapper(),
    NewsLocalDatasourceImpl(),
  );

  late GetArticlesUseCase getArticlesUseCase = GetArticlesUseCase(repo);
  late GetSourcesUseCase getSourcesUseCase = GetSourcesUseCase(repo);

  Future<void> _loadArticles(
    GetArticlesAction event,
    Emitter<NewsTabState> emit,
  ) async {
    try {
      emit(state.copy(isArticlesLoading: true));
      var response = await getArticlesUseCase(event.source.id);
      emit(state.copy(articles: response));
    } catch (e) {
      emit(state.copy(articleError: e.toString()));
    } finally {
      emit(state.copy(isArticlesLoading: false));
    }
  }

  FutureOr<void> _loadSources(
    GetSourcesAction event,
    Emitter<NewsTabState> emit,
  ) async {
    try {
      emit(state.copy(isSourcesLoading: true));
      var response = await getSourcesUseCase(event.category.id);
      emit(state.copy(sources: response));
      if (response.isNotEmpty) {
        await _loadArticles(GetArticlesAction(response.first), emit);
      }
    } catch (e) {
      emit(state.copy(sourcesError: e.toString()));
    } finally {
      emit(state.copy(isSourcesLoading: false));
    }
  }
}
