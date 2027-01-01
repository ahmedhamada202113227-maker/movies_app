import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/core/utils/app_routes.dart';
import 'package:movies_app/extensions/app_padding.dart';
import 'package:movies_app/shared/custom_text_button.dart';

import 'package:movies_app/shared/custom_text_field.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';

class LoginPageViewBody extends StatefulWidget {
  const LoginPageViewBody({super.key});

  @override
  State<LoginPageViewBody> createState() => _LoginPageViewBodyState();
}

class _LoginPageViewBodyState extends State<LoginPageViewBody> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginLogoAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.splashLogo
        : Assets.images.splashLogo;
    final loginPrefixEmailAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.emailTextFieldIcon
        : Assets.icons.emailTextFieldIcon;
    final loginPrefixPasswordAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.emailTextFieldIcon
        : Assets.icons.emailTextFieldIcon;
    final loginSuffixPasswordAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.visabilityTextFieldIcon
        : Assets.icons.visabilityTextFieldIcon;
    final loginLoginWithGoogleAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.googleIcon
        : Assets.icons.googleIcon;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          // ----------------------------
          // ---------- // loginLogoAsset
          // ----------------------------
          FittedBox(
            fit: .scaleDown,
            child: loginLogoAsset.image(
              height: context.height * 0.3,
              width: context.width * 0.3,
            ),
          ),
          // ---------------------------------
          // ---------- // loginTextFieldEmail
          // ---------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_email,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: loginPrefixEmailAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
          ),
          Gap(20),
          // ------------------------------------
          // ---------- // loginTextFieldPassword
          // ------------------------------------
          CustomTextField(
            hintTxt: context.appLocalizations!.text_field_password,
            textStyle: context.textTheme.displayMedium,
            preFixIcon: loginPrefixPasswordAsset.image(
              height: context.height * 0.06,
              width: context.width * 0.06,
            ),
            suFFixIcon: IconButton(
              onPressed: () {
                // todo : -------------------------
              },
              icon: loginSuffixPasswordAsset.image(
                height: context.height * 0.06,
                width: context.width * 0.06,
              ),
            ),
          ),
          Gap(20),
          // ---------------------------------
          // ---------- // loginForgetPassword
          // ---------------------------------
          InkWell(
            onTap: () {
              // todo : -------------------------
            },
            child: Text(
              context.appLocalizations!.forget_password,
              textAlign: .end,
              style: context.textTheme.displaySmall!.copyWith(
                color: context.colorScheme.primary,
              ),
            ),
          ),
          Gap(30),
          // -------------------------
          // ---------- // loginButton
          // -------------------------
          CustomTextButton(txt: context.appLocalizations!.login_button),
          Gap(30),
          // -------------------------------------
          // ---------- // loginDon'tHaveAnAccount
          // -------------------------------------
          Row(
            mainAxisAlignment: .center,
            children: [
              Text(
                context.appLocalizations!.dont_have_account,
                style: context.textTheme.displaySmall,
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.register);
                },
                child: Text(
                  context.appLocalizations!.create_one,
                  style: context.textTheme.displaySmall!.copyWith(
                    color: context.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          Gap(30),
          // --------------------------------------------
          // ---------- // loginOrMethodToLoginWithGoogle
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
          Gap(30),
          // ----------------------------------------
          // ---------- // loginLoginWithGoogleButton
          // ----------------------------------------
          CustomButton(
            widget: Row(
              spacing: 7,
              mainAxisAlignment: .center,
              children: [
                loginLoginWithGoogleAsset.image(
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
        ],
      ).horizontalPadding(12),
    );
  }
}
