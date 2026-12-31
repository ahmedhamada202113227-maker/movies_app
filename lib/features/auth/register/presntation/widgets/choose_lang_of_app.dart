import 'package:flutter/material.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';

class ChooseLangOfApp extends StatelessWidget {
  const new({
    super.key,
    required this.registerLangChoiceEnAsset,
    required this.registerLangChoiceArAsset,
  });

  final AssetGenImage registerLangChoiceEnAsset;
  final AssetGenImage registerLangChoiceArAsset;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: .scaleDown,
      child: Container(
        width: context.width * 0.3,
        decoration: BoxDecoration(
          border: Border.all(color: context.colorScheme.onPrimary),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            IconButton(
              onPressed: () {
                context.appLocalizationProvider.changeAppLanguage('en');
              },
              icon: registerLangChoiceEnAsset.image(),
            ),
            IconButton(
              onPressed: () {
                context.appLocalizationProvider.changeAppLanguage('ar');
              },
              icon: registerLangChoiceArAsset.image(),
            ),
          ],
        ),
      ),
    );
  }
}
