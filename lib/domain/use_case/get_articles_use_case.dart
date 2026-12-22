import 'package:new_c21_online/domain/repo/news_repo.dart';
import 'package:new_c21_online/domain/entity/article.dart';

class GetArticlesUseCase {
  NewsRepo newsRepo;

  GetArticlesUseCase(this.newsRepo);

  Future<List<Article>> call(String sourceId) async =>
      newsRepo.getArticle(sourceId);
}
