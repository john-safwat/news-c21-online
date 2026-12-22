import 'package:flutter/material.dart';
import 'package:new_c21_online/core/base/base_state.dart';

import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/domain/entity/news_category.dart';

import 'package:new_c21_online/ui/home/taps/news/news_view_model.dart';
import 'package:provider/provider.dart';

import '../../widgets/news_card_widget.dart';

class NewsTab extends StatefulWidget {
  final NewsCategory category;

  const NewsTab({required this.category, super.key});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends BaseState<NewsTab, NewsViewModel> {
  @override
  void initState() {
    super.initState();
    viewModel.loadSources(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<NewsViewModel>.value(
      value: viewModel,
      child: Consumer<NewsViewModel>(
        builder: (context, _, _) {
          if (viewModel.isSourcesLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (viewModel.sourcesError != null) {
            return Center(child: Text(viewModel.sourcesError.toString()));
          } else {
            if (viewModel.sources.isEmpty) {
              return Center(child: Text("There are no sources"));
            } else {
              return Column(
                children: [
                  DefaultTabController(
                    length: viewModel.sources.length,
                    child: TabBar(
                      tabs: viewModel.sources
                          .map(
                            (source) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                source.name ?? "",
                                style: context.labelSmall,
                              ),
                            ),
                          )
                          .toList(),
                      onTap: (index) {
                        viewModel.loadArticles(viewModel.sources[index]);
                      },
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      dividerHeight: 0,
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (_, _) {
                        if (viewModel.isArticlesLoading) {
                          return Center(child: CircularProgressIndicator());
                        } else if (viewModel.articleError != null) {
                          return Center(
                            child: Text(viewModel.articleError.toString()),
                          );
                        } else {
                          var articles = viewModel.articles;
                          if (articles.isEmpty) {
                            return Center(child: Text("There are no articles"));
                          } else {
                            return ListView.separated(
                              padding: EdgeInsets.all(16),
                              itemBuilder: (_, index) =>
                                  NewsCardWidget(article: articles[index]),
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
        },
      ),
    );
  }

  @override
  NewsViewModel createViewModel() => NewsViewModel();
}
