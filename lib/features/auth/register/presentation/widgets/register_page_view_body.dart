import 'package:movies_app/features/auth/register/presentation/widgets/register_page_view_body_bloc_listener.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';

import 'package:flutter/material.dart';

class RegisterPageViewBody extends StatelessWidget {
  const RegisterPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final registerPrefixNameAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.nameTextFieldIcon
        : Assets.icons.nameTextFieldIcon;
    final registerPrefixEmailAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.emailTextFieldIcon
        : Assets.icons.emailTextFieldIcon;
    final registerPrefixPasswordAsset =
        context.appThemeProvider.themeMode.isDark
        ? Assets.icons.emailTextFieldIcon
        : Assets.icons.emailTextFieldIcon;
    final registerSuffixPasswordAsset =
        context.appThemeProvider.themeMode.isDark
        ? Assets.icons.visabilityTextFieldIcon
        : Assets.icons.visabilityTextFieldIcon;
    final registerRegisterWithGoogleAsset =
        context.appThemeProvider.themeMode.isDark
        ? Assets.icons.googleIcon
        : Assets.icons.googleIcon;
    final registerLangChoiceArAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.arLang
        : Assets.images.arLang;
    final registerLangChoiceEnAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.enLang
        : Assets.images.enLang;

    return RegisterPageViewBodyBlocListener(
      nameFieldPreFixIcon: registerPrefixNameAsset.image(
        height: context.height * 0.06,
        width: context.width * 0.06,
      ),
      emailFieldPreFixIcon: registerPrefixEmailAsset.image(
        height: context.height * 0.06,
        width: context.width * 0.06,
      ),
      passwordFieldPreFixIcon: registerPrefixPasswordAsset,
      passwordFieldSuFFixIcon: registerSuffixPasswordAsset,
      confirmPasswordFieldPreFixIcon: registerSuffixPasswordAsset,
      googleIcon: registerRegisterWithGoogleAsset.image(
        height: context.height * 0.055,
        width: context.width * 0.055,
      ),
      registerLangChoiceArAsset: registerLangChoiceArAsset,
      registerLangChoiceEnAsset: registerLangChoiceEnAsset,
    );
  }
}
