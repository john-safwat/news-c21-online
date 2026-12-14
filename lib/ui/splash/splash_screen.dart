import 'package:flutter/material.dart';
import 'package:new_c21_online/core/extensions/context_extension.dart';
import 'package:new_c21_online/core/provider/app_config_provider.dart';
import 'package:new_c21_online/core/routes/app_routes.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: Image.asset(
                  "assets/images/${provider.isDark ? "dark" : "light"}/news_logo.png",
                  width: context.width * 0.8,
                ),
              ),
              Image.asset(
                "assets/images/${provider.isDark ? "dark" : "light"}/news_branding.png",
                width: context.width * 0.5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
