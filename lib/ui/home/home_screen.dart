import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:new_c21_online/ui/home/taps/home_tab.dart';
import 'package:new_c21_online/ui/home/taps/news_tab.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = -1;

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      drawer: Drawer(child: drawerUI(provider)),
      appBar: AppBar(
        title: Text(
          index == -1
              ? "Home"
              : provider.isEnglish
              ? categories[index].nameEn
              : categories[index].nameAr,
        ),
        actions: [
          IconButton(
            onPressed: () {
              // todo open search page
            },
            icon: Icon(IconsaxPlusLinear.search_normal),
          ),
        ],
      ),
      body: index == -1
          ? HomeTab(onCategoryClick: changeSelectedIndex)
          : NewsTab(category: categories[index]),
    );
  }

  Widget drawerUI(AppConfigProvider provider) {
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          color: context.colors.primary,
          child: Center(child: Text("News App", style: context.titleMedium!.copyWith(
            color: context.colors.surface
          ))),
        ),
        16.verticalSpacing,
        InkWell(
          onTap: () {
            changeSelectedIndex(-1);
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(IconsaxPlusLinear.home),
                16.horizontalSpacing,
                Text("Go To Home", style: context.labelMedium),
              ],
            ),
          ),
        ),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Divider()),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(IconsaxPlusLinear.color_swatch),
              8.horizontalSpacing,
              Text("Theme", style: context.labelMedium),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1, color: context.colors.primary),
          ),
          child: DropdownButton<ThemeMode>(
            value: provider.themeMode,
            isExpanded: true,
            underline: SizedBox(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            items: [
              DropdownMenuItem<ThemeMode>(
                value: ThemeMode.dark,
                child: Text("Dark"),
              ),
              DropdownMenuItem<ThemeMode>(
                value: ThemeMode.light,
                child: Text("Light"),
              ),
            ],
            onChanged: (ThemeMode? value) {
              provider.changeTheme(value ?? ThemeMode.dark);
            },
          ),
        ),
        16.verticalSpacing,
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Divider()),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(IconsaxPlusLinear.language_circle),
              8.horizontalSpacing,
              Text("Language", style: context.labelMedium),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1, color: context.colors.primary),
          ),
          child: DropdownButton<String>(
            value: provider.locale,
            isExpanded: true,
            underline: SizedBox(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            items: [
              DropdownMenuItem<String>(
                value: "en",
                child: Text("English"),
              ),
              DropdownMenuItem<String>(
                value: "ar",
                child: Text("Arabic"),
              ),
            ],
            onChanged: (String? value) {
              provider.changeLanguage(value ?? "en");
            },
          ),
        ),
      ],
    );
  }

  void changeSelectedIndex(int index) {
    setState(() {
      this.index = index;
    });
  }
}
