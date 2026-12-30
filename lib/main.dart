import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/utils/app_colors.dart';
import 'package:movies_app/core/utils/app_routes.dart';
import 'package:movies_app/features/splash/views/splash_page_view.dart';
import 'package:movies_app/providers/app_config_provider.dart';
import 'package:movies_app/providers/app_localization_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppThemeProvider()),
        ChangeNotifierProvider(create: (context) => AppLocalizationProvider()),
      ],
      child: Consumer2<AppThemeProvider, AppLocalizationProvider>(
        builder: (context, appThemeProvider, appLocalizationProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Movies App',
            theme: AppTheme(appColorsTheme: DarkColors()).themeData,
            themeMode: appThemeProvider.themeMode,
            routes: {AppRoutes.splash: (context) => SplashPageView()},
            initialRoute: AppRoutes.splash,
          );
        },
      ),
    );
  }
}
