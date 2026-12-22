import 'package:new_c21_online/data/models/articles_response.dart';
import 'package:new_c21_online/data/models/sources_response.dart';
import 'package:new_c21_online/domain/entity/article.dart';
import 'package:new_c21_online/domain/entity/source.dart';

class NewsMapper {
  List<Source> mapSourcesResponseToSources(SourcesResponse response) {
    return (response.sources ?? [])
        .map((source) => Source(source.id ?? "", source.name ?? ""))
        .toList();
  }

  List<Article> mapArticlesResponseToArticles(ArticlesResponse response) {
    return (response.articles ?? [])
        .map(
          (article) => Article(
            article.author ?? "",
            article.title ?? "",
            article.url ?? "",
            article.urlToImage ?? "",
            article.publishedAt ?? "",
          ),
        )
        .toList();
  }
}
