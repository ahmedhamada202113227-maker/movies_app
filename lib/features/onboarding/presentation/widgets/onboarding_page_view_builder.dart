import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/core/utils/app_routes.dart';

import '../../../../extensions/app_build_context_extension.dart';
import '../../../../extensions/app_padding.dart';
import '../../../../shared/custom_text_button.dart';
import '../../data/OnboardingModel.dart';

class OnboardingPageViewBodyBuilder extends StatefulWidget {
  const OnboardingPageViewBodyBuilder({super.key});

  @override
  State<OnboardingPageViewBodyBuilder> createState() =>
      _OnboardingPageViewBodyBuilderState();
}

class _OnboardingPageViewBodyBuilderState
    extends State<OnboardingPageViewBodyBuilder> {
  List<OnboardingModel> get onboardingList =>
      OnboardingModel.getOnboardingList(context);

  late PageController controller;

  @override
  void initState() {
    controller = PageController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: onboardingList.length,
      itemBuilder: (context, index) {
        return Stack(
          alignment: .bottomEnd,
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(onboardingList[index].img),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              height: context.height * 0.35,
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: .stretch,
                mainAxisAlignment: .center,
                children: [
                  FittedBox(
                    fit: .scaleDown,
                    child: Text(
                      onboardingList[index].title,
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colorScheme.primary,
                        fontSize: 30,
                      ),
                      maxLines: 1,
                      textAlign: .center,
                    ),
                  ),
                  Gap(10),
                  Text(
                    onboardingList[index].subtitle ?? '',
                    style: context.textTheme.bodySmall!.copyWith(
                      color: context.colorScheme.onError,
                      fontSize: 20,
                    ),
                    maxLines: 3,
                    textAlign: .center,
                  ),
                  Gap(10),
                  CustomTextButton(
                    onPressed: () =>
                        _onPageNext(index: index, context: context),
                    txt: index == onboardingList.length - 1
                        ? context.appLocalizations!.finish_button
                        : context.appLocalizations!.next_button,
                  ),
                  Gap(10),
                  OutlinedButton(
                    onPressed: () => _onPagePrevious(index: index),
                    child: Text(context.appLocalizations!.back_button),
                  ),
                ],
              ).horizontalPadding(16).verticalPadding(8),
            ),
          ],
        );
      },
    );
  }

  void _onPageNext({required int index, required BuildContext context}) {
    if (index == onboardingList.length - 1) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } else {
      controller.jumpToPage(index + 1);
    }
    setState(() {});
  }

  void _onPagePrevious({required int index}) {
    if (index == onboardingList.indexOf(onboardingList[index - 1])) {
      return;
    } else {
      controller.jumpToPage(index - 1);
    }
    setState(() {});
  }
}
