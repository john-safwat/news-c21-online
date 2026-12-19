import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:new_c21_online/core/base/base_state.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/extensions/widget_extension.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/core/routes/app_routes.dart';
import 'package:new_c21_online/models/news_category.dart';
import 'package:new_c21_online/ui/home/home_view_model.dart';
import 'package:new_c21_online/ui/home/taps/home/home_tab.dart';
import 'package:new_c21_online/ui/home/taps/news/news_tab.dart';
import 'package:provider/provider.dart';

import 'home_navigator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseState<HomeScreen, HomeViewModel> implements HomeNavigator {
  @override
  void goBack() {
    Navigator.pop(context);
  }

  @override
  void goToSearchScreen() {
    Navigator.pushNamed(context, AppRoutes.search);
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider appConfigProvider = Provider.of<AppConfigProvider>(
      context,
    );
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<HomeViewModel>(
        builder: (context, provider, child) => Scaffold(
          drawer: Drawer(child: drawerUI(appConfigProvider)),
          appBar: AppBar(
            title: Text(
              viewModel.index == -1
                  ? "Home"
                  : appConfigProvider.isEnglish
                  ? categories[viewModel.index].nameEn
                  : categories[viewModel.index].nameAr,
            ),
            actions: [
              IconButton(
                onPressed: () {
                  viewModel.navigateToSearch();
                },
                icon: Icon(IconsaxPlusLinear.search_normal),
              ),
            ],
          ),
          body: viewModel.index == -1
              ? HomeTab(onCategoryClick: viewModel.changeSelectedIndex)
              : NewsTab(category: categories[viewModel.index]),
        ),
      ),
    );
  }

  Widget drawerUI(AppConfigProvider provider) {
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          color: context.colors.primary,
          child: Center(
            child: Text(
              "News App",
              style: context.titleMedium!.copyWith(
                color: context.colors.surface,
              ),
            ),
          ),
        ),
        16.verticalSpacing,
        InkWell(
          onTap: () {
            viewModel.changeSelectedIndex(-1);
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        ),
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
              DropdownMenuItem<String>(value: "en", child: Text("English")),
              DropdownMenuItem<String>(value: "ar", child: Text("Arabic")),
            ],
            onChanged: (String? value) {
              provider.changeLanguage(value ?? "en");
            },
          ),
        ),
      ],
    );
  }

  @override
  HomeViewModel createViewModel() => HomeViewModel();
}
