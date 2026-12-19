import 'package:flutter/material.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  final Function(int) onCategoryClick;

  const HomeTab({required this.onCategoryClick, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemBuilder: (_, index) =>
          _buildHomeCard(context, categories[index], index , onCategoryClick),
      separatorBuilder: (_, _) => 16.verticalSpacing,
      itemCount: categories.length,
    );
  }

  Widget _buildHomeCard(
    BuildContext context,
    NewsCategory category,
    int index,
    Function(int) onCategoryClick,
  ) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return InkWell(
      onTap: (){
        onCategoryClick(index);
      },
      child: Stack(
        alignment: index % 2 == 0 ? .centerEnd : .centerStart,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              "assets/images/${provider.isDark ? "dark" : "light"}/${category.image}",
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: index % 2 == 0 ? .end : .start,
                children: [
                  Text(
                    category.nameEn,
                    style: context.titleLarge!.copyWith(
                      color: context.colors.surface,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: context.colors.surface.withAlpha(80),
                      borderRadius: BorderRadius.circular(1000),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        index % 2 != 0
                            ? Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: context.colors.surface,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.arrow_back_ios_new),
                              )
                            : 0.verticalSpacing,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "View All",
                            style: context.titleMedium!.copyWith(
                              color: context.colors.primary,
                            ),
                          ),
                        ),
                        index % 2 == 0
                            ? Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: context.colors.surface,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.arrow_forward_ios_rounded),
                              )
                            : 0.verticalSpacing,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
