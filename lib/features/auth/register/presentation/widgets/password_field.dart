import 'package:flutter/material.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';
import '../../../../../shared/custom_text_field.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({
    super.key,
    required this.registerPrefixPasswordAsset,
    required this.registerSuffixPasswordAsset,
    required this.passwordController,
    this.isSecured = true,
    this.onPressed,
    required this.hintTxt,
    this.validator,
    this.onSaved,
    this.onChange,
  });

  final AssetGenImage registerPrefixPasswordAsset;
  final AssetGenImage registerSuffixPasswordAsset;
  final TextEditingController passwordController;
  final bool isSecured;
  final void Function()? onPressed;
  final String hintTxt;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final void Function(String)? onChange;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      validator: validator,
      obscureText: isSecured,
      hintTxt: hintTxt,
      textStyle: context.textTheme.displayMedium,
      preFixIcon: registerPrefixPasswordAsset.image(
        height: context.height * 0.06,
        width: context.width * 0.06,
      ),
      suFFixIcon: IconButton(
        onPressed: onPressed,
        icon: isSecured
            ? registerSuffixPasswordAsset.image(
                height: context.height * 0.06,
                width: context.width * 0.06,
              )
            : Icon(Icons.visibility),
      ),
      onSaved: onSaved,
      onChange: onChange,
      // controller: passwordController,
    );
  }
}
