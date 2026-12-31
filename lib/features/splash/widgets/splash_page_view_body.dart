import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/utils/app_assets.dart';

import '../../../core/utils/app_routes.dart';
import '../../../extensions/app_build_context_extension.dart';

class SplashPageViewBody extends StatelessWidget {
  const SplashPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final splashAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.splashLogo
        : Assets.images.splashLogo;
    final routeLogoAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.routeLogo
        : Assets.images.routeLogo;
    return Column(
      children: [
        Expanded(flex: 2, child: SizedBox()),
        Expanded(
          flex: 2,
          child: Center(
            child: ZoomIn(
              duration: Duration(seconds: 4),
              child: splashAsset.image(
                width: context.width * 0.35,
                height: context.height * 0.35,
              ),
            ),
          ),
        ),
        ShakeY(
          delay: Duration(seconds: 4),
          onFinish: (direction) {
            // todo : navigate to lets start screen
            Navigator.pushNamed(context, AppRoutes.letsStart);
          },
          child: routeLogoAsset.image(
            width: context.width * 0.4,
            height: context.height * 0.4,
          ),
        ),
      ],
    );
  }
}
