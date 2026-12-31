import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/utils/app_colors.dart';
import 'package:movies_app/core/utils/app_routes.dart';
import 'package:movies_app/features/auth/login/presntation/views/login_page_view.dart';
import 'package:movies_app/features/auth/register/presntation/views/register_page_view.dart';
import 'package:movies_app/features/splash/views/splash_page_view.dart';
import 'package:movies_app/providers/app_config_provider.dart';
import 'package:movies_app/providers/app_localization_provider.dart';
import 'package:provider/provider.dart';

import 'core/services/bloc_observer.dart';
import 'core/services/service_locator.dart';
import 'features/lets_start/views/lets_start_page_view.dart';
import 'features/onboarding/presentation/views/onboarding_page_view.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Bloc.observer = MyBlocObserver();
  serviceLocator();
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
            localizationsDelegates: [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(appLocalizationProvider.defaultAppLanguage),
            theme: AppTheme(appColorsTheme: DarkColors()).themeData,
            themeMode: appThemeProvider.themeMode,
            routes: {
              AppRoutes.splash: (context) => SplashPageView(),
              AppRoutes.letsStart: (context) => LetsStartPageView(),
              AppRoutes.onboarding: (context) => OnboardingPageView(),
              AppRoutes.login: (context) => LoginPageView(),
              AppRoutes.register: (context) => RegisterPageView(),
            },
            initialRoute: AppRoutes.splash,
          );
        },
      ),
    );
  }
}
