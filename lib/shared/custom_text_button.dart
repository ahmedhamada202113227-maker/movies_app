import 'package:flutter/material.dart';

import '../extensions/app_build_context_extension.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key, required this.txt, this.onPressed});

  final String txt;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        txt,
        textAlign: .center,
        style: context.textTheme.headlineLarge!.copyWith(
          fontSize: 18,
          color: context.appThemeProvider.themeMode.isDark
              ? context.colorScheme.shadow
              : context.colorScheme.shadow,
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.widget, this.onPressed});

  final Widget widget;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        fixedSize: Size(.infinity, 40),
        textStyle: context.textTheme.headlineSmall,
        foregroundColor: context.colorScheme.scrim,
      ),
      child: widget,
    );
  }
}
