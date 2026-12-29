import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_c21_online/core/base/base_state.dart';

import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/domain/entity/news_category.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab_actions.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab_logic.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab_state.dart';

import '../../widgets/news_card_widget.dart';

class NewsTab extends StatefulWidget {
  final NewsCategory category;

  const NewsTab({required this.category, super.key});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends State<NewsTab> {
  NewsTabCubit cubit = NewsTabCubit();

  @override
  void initState() {
    super.initState();
    cubit.add(GetSourcesAction(widget.category));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocConsumer<NewsTabCubit, NewsTabState>(
        listener: (context, state) {
          // used when i need to do action
          print(state.sources);
        },
        builder: (context, state) {
          if (state.isSourcesLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state.sourcesError != null) {
            return Center(child: Text(state.sourcesError.toString()));
          } else {
            if (state.sources.isEmpty) {
              return Center(child: Text("There are no sources"));
            } else {
              return Column(
                children: [
                  DefaultTabController(
                    length: state.sources.length,
                    child: TabBar(
                      tabs: state.sources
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
                        cubit.add(GetArticlesAction(state.sources[index]));
                      },
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      dividerHeight: 0,
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (_, _) {
                        if (state.isArticlesLoading) {
                          return Center(child: CircularProgressIndicator());
                        } else if (state.articleError != null) {
                          return Center(
                            child: Text(state.articleError.toString()),
                          );
                        } else {
                          var articles = state.articles;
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
}
