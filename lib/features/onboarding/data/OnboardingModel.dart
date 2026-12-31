import 'package:flutter/cupertino.dart';

import '../../../extensions/app_build_context_extension.dart';

class OnboardingModel {
  final String img;
  final String title;
  final String? subtitle;

  OnboardingModel({required this.img, required this.title, this.subtitle});

  static List<OnboardingModel> getOnboardingList(BuildContext context) {
    return [
      OnboardingModel(
        img: 'assets/images/onboarding1.png',
        title: context.appLocalizations!.onboarding_1_title,
        subtitle: context.appLocalizations!.onboarding_1_desc,
      ),
      OnboardingModel(
        img: 'assets/images/onboarding2.png',
        title: context.appLocalizations!.onboarding_2_title,
        subtitle: context.appLocalizations!.onboarding_2_desc,
      ),
      OnboardingModel(
        img: 'assets/images/onboarding3.png',
        title: context.appLocalizations!.onboarding_3_title,
        subtitle: context.appLocalizations!.onboarding_3_desc,
      ),
      OnboardingModel(
        img: 'assets/images/onboarding4.png',
        title: context.appLocalizations!.onboarding_4_title,
        subtitle: context.appLocalizations!.onboarding_4_desc,
      ),
      OnboardingModel(
        img: 'assets/images/onboarding1.png',
        title: context.appLocalizations!.onboarding_5_title,
      ),
    ];
  }
}
