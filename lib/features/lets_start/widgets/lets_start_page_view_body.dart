import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/core/utils/app_routes.dart';
import 'package:movies_app/extensions/app_padding.dart';
import 'package:movies_app/shared/custom_text_button.dart';

import '../../../core/utils/app_assets.dart';
import '../../../extensions/app_build_context_extension.dart';

class LetsStartPageViewBody extends StatelessWidget {
  const LetsStartPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final letsStartAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.images.letsStart
        : Assets.images.letsStart;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(letsStartAsset.path),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(child: SizedBox()),
          FittedBox(
            fit: .scaleDown,
            child: Text(
              context.appLocalizations!.lets_start_title,
              style: context.textTheme.bodyMedium!.copyWith(
                fontWeight: .w700,
                color: context.colorScheme.primary,
              ),
              maxLines: 1,
              textAlign: .center,
            ),
          ),
          Gap(10),
          Text(
            context.appLocalizations!.lets_start_desc,
            style: context.textTheme.bodySmall!.copyWith(
              color: context.colorScheme.onError,
              fontWeight: .w700,
              fontSize: 20,
            ),
            textAlign: .center,
          ),
          Gap(10),
          CustomTextButton(
            onPressed: () {
              // todo : navigate to onboarding page
              Navigator.pushNamed(context, AppRoutes.onboarding);
            },
            txt: context.appLocalizations!.lets_start_button,
          ),
          Gap(20),
        ],
      ).horizontalPadding(16),
    );
  }
}
