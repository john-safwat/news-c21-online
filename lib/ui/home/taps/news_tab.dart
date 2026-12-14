import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:new_c21_online/api_client/api_client.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:new_c21_online/models/sources_response.dart';

class NewsTab extends StatelessWidget {
  final NewsCategory category;

  const NewsTab({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: ApiClient().getSources(category.id),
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
            return Column(
              children: [
                DefaultTabController(length: sources.length, child: TabBar(
                  tabs: sources.map((source)=> Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(source.name??"" , style: context.labelSmall,),
                  )).toList(),
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerHeight: 0,
                ))
              ],
            );
          }
        }
      },
    );
  }
}
