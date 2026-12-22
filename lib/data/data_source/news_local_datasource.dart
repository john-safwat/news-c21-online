import 'package:new_c21_online/data/models/articles_response.dart';

abstract interface class NewsLocalDatasource{
  Future<void> saveArticles(ArticlesResponse response);
}