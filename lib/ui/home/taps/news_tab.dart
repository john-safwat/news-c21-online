import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:new_c21_online/api_client/dio_provider.dart';
import 'package:new_c21_online/api_client/news_api_client.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/models/articles_response.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:new_c21_online/models/sources_response.dart';

import '../widgets/news_card_widget.dart';

class NewsTab extends StatelessWidget {
  final NewsCategory category;

  const NewsTab({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: NewsApiClient(provideDio()).getSources(category.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == .waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        } else {
          var sources = snapshot.data?.sources ?? [];
          if (sources.isEmpty) {
            return Center(child: Text("There are no sources"));
          } else {
            return NewsBody(sources: sources);
          }
        }
      },
    );
  }
}

class NewsBody extends StatefulWidget {
  final List<SourceResponse> sources;

  const NewsBody({required this.sources, super.key});

  @override
  State<NewsBody> createState() => _NewsBodyState();
}

class _NewsBodyState extends State<NewsBody> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: widget.sources.length,
          child: TabBar(
            tabs: widget.sources
                .map(
                  (source) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(source.name ?? "", style: context.labelSmall),
                  ),
                )
                .toList(),
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerHeight: 0,
          ),
        ),
        Expanded(
          child: FutureBuilder<ArticlesResponse>(
            future: NewsApiClient(provideDio()).getArticles(
              widget.sources[selectedIndex].id ?? "",
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == .waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              } else {
                var articles = snapshot.data?.articles ?? [];
                if (articles.isEmpty) {
                  return Center(child: Text("There are no articles"));
                } else {
                  return ListView.separated(
                    padding: EdgeInsets.all(16),
                    itemBuilder: (_, index) => NewsCardWidget(article: articles[index],),
                    separatorBuilder: (_, _) => 16.verticalSpacing,
                    itemCount: articles.length,
                  );
                }
              }
            },
          ),
        ),
      ],
    );
  }
}
