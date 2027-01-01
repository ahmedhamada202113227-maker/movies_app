import 'package:flutter/material.dart';

import '../extensions/app_build_context_extension.dart';

class CustomORDivider extends StatelessWidget {
  const CustomORDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}
