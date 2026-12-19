import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:new_c21_online/core/l10n/app_localizations.dart';
import 'package:new_c21_online/core/l10n/app_localizations_ar.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/core/routes/app_routes.dart';
import 'package:new_c21_online/core/theme/app_colors.dart';
import 'package:new_c21_online/core/theme/app_theme.dart';
import 'package:new_c21_online/ui/home/home_screen.dart';
import 'package:new_c21_online/ui/search/search_screen.dart';
import 'package:new_c21_online/ui/splash/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppConfigProvider>(
      create: (context) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, provider, _) => MaterialApp(
          routes: {
            AppRoutes.splash: (_) => SplashScreen(),
            AppRoutes.home: (_) => HomeScreen(),
            AppRoutes.search: (_) => SearchScreen(),
          },
          initialRoute: AppRoutes.splash,
          themeMode: provider.themeMode,
          theme: AppTheme(LightColors()).theme,
          darkTheme: AppTheme(DarkColors()).theme,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale(provider.locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
        ),
      ),
    );
  }
}
