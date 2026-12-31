import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/extensions/app_padding.dart';
import 'package:movies_app/shared/custom_text_button.dart';
import 'package:movies_app/shared/custom_text_field.dart';

import 'avatar_slider.dart';
import 'choose_lang_of_app.dart';

class RegisterPageViewBody extends StatefulWidget {
  const RegisterPageViewBody({super.key});

  @override
  State<RegisterPageViewBody> createState() => _RegisterPageViewBodyState();
}

class _RegisterPageViewBodyState extends State<RegisterPageViewBody> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  List<AssetGenImage> assetsAvatarList = [
    Assets.images.avatarChoice1,
    Assets.images.avatarChoice2,
    Assets.images.avatarChoice3,
    Assets.images.avatarChoice4,
    Assets.images.avatarChoice5,
    Assets.images.avatarChoice6,
    Assets.images.avatarChoice7,
  ];

  @override
  Widget build(BuildContext context) {
    final registerLogoAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.splashLogo
        : Assets.images.splashLogo;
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

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          // ----------------------------------
          // ---------- // registerAvatarSlider
          // ----------------------------------
          AvatarSlider(
            loginLogoAsset: registerLogoAsset,
            assetsAvatarList: assetsAvatarList,
          ),
          // ---------------------------------
          // ---------- // registerTextFieldName
          // ---------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_name,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: registerPrefixNameAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
          ),
          Gap(20),
          // ------------------------------------
          // ---------- // registerTextFieldEmail
          // ------------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_email,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: registerPrefixEmailAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
          ),
          Gap(20),
          // ---------------------------------------
          // ---------- // registerTextFieldPassword
          // ---------------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_password,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: registerPrefixPasswordAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
            suFFixIcon: IconButton(
              onPressed: () {
                // todo : -------------------------
              },
              icon: registerSuffixPasswordAsset.image(
                height: context.height * 0.06,
                width: context.width * 0.06,
              ),
            ),
          ),
          Gap(20),
          // ----------------------------------------------
          // ---------- // registerTextFieldConfirmPassword
          // ----------------------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_confirm_password,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: registerPrefixPasswordAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
            suFFixIcon: IconButton(
              onPressed: () {
                // todo : -------------------------
              },
              icon: registerSuffixPasswordAsset.image(
                height: context.height * 0.06,
                width: context.width * 0.06,
              ),
            ),
          ),
          Gap(20),
          // ------------------------------------
          // ---------- // registerTextFieldPhone
          // ------------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_phone,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: registerPrefixPasswordAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
          ),
          Gap(20),
          // -------------------------
          // ---------- // registerButton
          // -------------------------
          CustomTextButton(txt: context.appLocalizations!.register_button),
          Gap(15),
          // --------------------------------------------
          // ---------- // registerOrMethodToLoginWithGoogle
          // --------------------------------------------
          Row(
            children: [
              Expanded(child: Divider()),
              Text(
                context.appLocalizations!.or,
                textAlign: .center,
                style: context.textTheme.displaySmall!.copyWith(
                  color: context.colorScheme.primary,
                ),
              ),
              Expanded(child: Divider()),
            ],
          ),
          Gap(15),
          // -------------------------------------------
          // ---------- // registerLoginWithGoogleButton
          // -------------------------------------------
          CustomButton(
            widget: Row(
              spacing: 7,
              mainAxisAlignment: .center,
              children: [
                registerRegisterWithGoogleAsset.image(
                  height: context.height * 0.055,
                  width: context.width * 0.055,
                ),
                Text(
                  context.appLocalizations!.login_with_google,
                  style: context.textTheme.headlineSmall!.copyWith(
                    fontSize: 16,
                    fontWeight: .w600,
                    color: context.appThemeProvider.themeMode.isDark
                        ? context.colorScheme.shadow
                        : context.colorScheme.shadow,
                  ),
                ),
              ],
            ),
          ),
          Gap(15),
          // -------------------------------------
          // ---------- // registerChooseLangOfApp
          // -------------------------------------
          ChooseLangOfApp(
            registerLangChoiceEnAsset: registerLangChoiceEnAsset,
            registerLangChoiceArAsset: registerLangChoiceArAsset,
          ),
        ],
      ).horizontalPadding(12),
    );
  }
}
