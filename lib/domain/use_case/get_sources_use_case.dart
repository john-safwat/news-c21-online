import 'package:new_c21_online/domain/repo/news_repo.dart';
import 'package:new_c21_online/domain/entity/source.dart';

class GetSourcesUseCase {
  NewsRepo repo;

  GetSourcesUseCase(this.repo);

  Future<List<Source>> call(String categoryId) async =>
      repo.getSources(categoryId);
}
