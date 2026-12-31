import 'package:flutter/material.dart';

import '../widgets/onboarding_page_view_body.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: OnboardingPageViewBody()));
  }
}
