import 'package:new_c21_online/domain/entity/article.dart';
import 'package:new_c21_online/domain/entity/source.dart';

abstract interface class NewsRepo {
  Future<List<Source>> getSources(String categoryId);
  Future<List<Article>> getArticle(String sourceId);
}