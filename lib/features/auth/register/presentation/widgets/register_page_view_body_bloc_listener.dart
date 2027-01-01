import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/features/auth/register/presentation/widgets/password_field.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';
import '../../../../../extensions/app_padding.dart';
import '../../../../../shared/custom_avatar_slider.dart';
import '../../../../../shared/custom_or_divider.dart';
import '../../../../../shared/custom_text_button.dart';
import '../../../../../shared/custom_text_field.dart';
import '../../../../../shared/snack_bar_widget.dart';
import '../../../manager/register_cubit.dart';
import 'choose_lang_of_app.dart';
import 'create_account_button_bloc_builder.dart';

class RegisterPageViewBodyBlocListener extends StatefulWidget {
  const RegisterPageViewBodyBlocListener({
    super.key,
    required this.nameFieldPreFixIcon,
    required this.emailFieldPreFixIcon,
    required this.passwordFieldPreFixIcon,
    required this.confirmPasswordFieldPreFixIcon,
    required this.passwordFieldSuFFixIcon,
    required this.googleIcon,
    required this.registerLangChoiceEnAsset,
    required this.registerLangChoiceArAsset,
  });

  final Widget nameFieldPreFixIcon;
  final Widget emailFieldPreFixIcon;
  final AssetGenImage passwordFieldPreFixIcon;
  final AssetGenImage passwordFieldSuFFixIcon;
  final AssetGenImage confirmPasswordFieldPreFixIcon;
  final Widget googleIcon;
  final AssetGenImage registerLangChoiceEnAsset;
  final AssetGenImage registerLangChoiceArAsset;

  @override
  State<RegisterPageViewBodyBlocListener> createState() =>
      _RegisterPageViewBodyBlocListenerState();
}

class _RegisterPageViewBodyBlocListenerState
    extends State<RegisterPageViewBodyBlocListener> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  late bool isSecured = true;
  late bool isSecuredConfirm = true;
  int selectedAvatarIndex = 0;

  List<AssetGenImage> assetsAvatarList = [
    Assets.images.avatarChoice1,
    Assets.images.avatarChoice2,
    Assets.images.avatarChoice3,
    Assets.images.avatarChoice4,
    Assets.images.avatarChoice5,
    Assets.images.avatarChoice6,
    Assets.images.avatarChoice7,
  ];

  String get selectedAvatarPhotoUrl =>
      assetsAvatarList[selectedAvatarIndex].path;

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          SnackBarWidget.show(
            context: context,
            animatedSnackBarType: .success,
            massage: 'created account successfully',
          );
          Future.delayed(
            Duration(milliseconds: 2000),
            () => Navigator.pop(context),
          );
        }
        if (state is RegisterFailer) {
          return SnackBarWidget.show(
            context: context,
            animatedSnackBarType: .error,
            massage: state.message,
          );
        }
      },
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          autovalidateMode: autoValidateMode,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              // ----------------------------------
              // ---------- // registerAvatarSlider
              // ----------------------------------
              // AvatarSlider(
              //   loginLogoAsset: registerLogoAsset,
              //   assetsAvatarList: assetsAvatarList,
              // ),
              Gap(20),
              // ----------------------------------
              // ---------- // registerAvatarSlider
              // ----------------------------------
              CustomAvatarSlider(
                selectedAvatarIndex: selectedAvatarIndex,
                assetsAvatarList: assetsAvatarList,
                onAvatarSelected: (index) {
                  setState(() {
                    selectedAvatarIndex = index;
                  });
                },
              ),
              Gap(30),
              // -----------------------------------
              // ---------- // registerTextFieldName
              // -----------------------------------
              CustomTextField(
                hintTxt: context.appLocalizations!.text_field_name,
                textStyle: context.textTheme.displayMedium,
                preFixIcon: widget.nameFieldPreFixIcon,
                onSaved: (value) {
                  nameController.text = value!;
                },
                // controller: nameController,
              ),
              Gap(20),
              // ------------------------------------
              // ---------- // registerTextFieldEmail
              // ------------------------------------
              CustomTextField(
                hintTxt: context.appLocalizations!.text_field_email,
                textStyle: context.textTheme.displayMedium,
                preFixIcon: widget.emailFieldPreFixIcon,
                onSaved: (value) {
                  emailController.text = value!;
                },
                // controller: emailController,
              ),
              Gap(20),
              // ---------------------------------------
              // ---------- // registerTextFieldPassword
              // ---------------------------------------
              PasswordField(
                hintTxt: context.appLocalizations!.text_field_password,
                registerPrefixPasswordAsset: widget.passwordFieldPreFixIcon,
                registerSuffixPasswordAsset: widget.passwordFieldSuFFixIcon,
                passwordController: passwordController,
                onPressed: () {
                  isSecured = !isSecured;
                  setState(() {});
                },
                onSaved: (value) {
                  passwordController.text = value!;
                },
                onChange: (value) {
                  passwordController.text = value;
                },
                isSecured: isSecured,
              ),
              Gap(20),
              // ----------------------------------------------
              // ---------- // registerTextFieldConfirmPassword
              // ----------------------------------------------
              PasswordField(
                hintTxt: context.appLocalizations!.text_field_confirm_password,
                registerPrefixPasswordAsset: widget.passwordFieldPreFixIcon,
                registerSuffixPasswordAsset: widget.passwordFieldSuFFixIcon,
                passwordController: passwordController,
                onPressed: () {
                  isSecuredConfirm = !isSecuredConfirm;
                  setState(() {});
                },
                isSecured: isSecuredConfirm,
                onSaved: (value) {
                  confirmPasswordController.text = value!;
                },
                onChange: (value) {
                  confirmPasswordController.text = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              Gap(20),
              // ------------------------------------
              // ---------- // registerTextFieldPhone
              // ------------------------------------
              // CustomTextField(
              //   hintTxt: context.appLocalizations!.text_field_phone,
              //   textStyle: context.textTheme.displayMedium,
              //   preFixIcon: registerPrefixPasswordAsset.image(
              //     height: context.height * 0.06,
              //     width: context.width * 0.06,
              //   ),
              //   onSaved: (value) {
              //     phoneController.text = value!;
              //   },
              //   // controller: phoneController,
              // ),
              // Gap(20),
              // ----------------------------
              // ---------- // registerButton
              // ----------------------------
              CreateAccountButtonBlocBuilder(
                formKey: formKey,
                nameController: nameController,
                emailController: emailController,
                passwordController: passwordController,
                confirmPasswordController: confirmPasswordController,
                assetsAvatarList: assetsAvatarList,
                selectedAvatarIndex: selectedAvatarIndex,
              ),
              Gap(15),
              // -----------------------------------------------
              // ---------- // registerOrMethodToLoginWithGoogle
              // -----------------------------------------------
              CustomORDivider(),
              Gap(15),
              // -------------------------------------------
              // ---------- // registerLoginWithGoogleButton
              // -------------------------------------------
              CustomButton(
                onPressed: () {
                  // todo : ---------------------------
                },
                widget: Row(
                  spacing: 7,
                  mainAxisAlignment: .center,
                  children: [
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
                registerLangChoiceEnAsset: widget.registerLangChoiceEnAsset,
                registerLangChoiceArAsset: widget.registerLangChoiceArAsset,
              ),
            ],
          ).horizontalPadding(12),
        ),
      ),
    );
  }
}
