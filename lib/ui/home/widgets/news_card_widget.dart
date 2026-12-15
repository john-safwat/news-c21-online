import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/models/articles_response.dart';
import 'package:provider/provider.dart';

class NewsCardWidget extends StatelessWidget {
  final Article article;

  const NewsCardWidget({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(width: 1, color: context.colors.primary),
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 8,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage ?? "",
              imageBuilder: ((context, imageProvider) =>
                  Image(image: imageProvider , fit: .cover,)),
              placeholder: (_, _) => Center(
                child: Image.asset(
                  "assets/images/${provider.isDark ? "dark" : "light"}/news_logo.png",
                ),
              ),
              errorWidget: (_, _, _) => Center(
                child: Image.asset(
                  "assets/images/${provider.isDark ? "dark" : "light"}/news_logo.png",
                ),
              ),
              height: 200,
              width: double.infinity,

            ),
          ),
          Text(
            article.title ?? "",
            style: context.labelMedium!.copyWith(color: context.colors.primary),
          ),

          Row(
            children: [
              Expanded(
                child: Text(article.author ?? "", style: context.bodySmall),
              ),
              Text(article.publishedAt ?? "", style: context.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}
