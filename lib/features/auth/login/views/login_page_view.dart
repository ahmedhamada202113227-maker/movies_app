import 'package:flutter/material.dart';

import '../widgets/login_page_view_body.dart';

class LoginPageView extends StatelessWidget {
  const LoginPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: LoginPageViewBody()));
  }
}
