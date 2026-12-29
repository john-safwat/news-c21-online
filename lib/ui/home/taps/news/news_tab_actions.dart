import 'package:new_c21_online/domain/entity/news_category.dart';
import 'package:new_c21_online/domain/entity/source.dart';

sealed class NewsTabActions {}

class GetSourcesAction extends NewsTabActions {
  final NewsCategory category;

  GetSourcesAction(this.category);
}

class GetArticlesAction extends NewsTabActions {
  final Source source;

  GetArticlesAction(this.source);
}


