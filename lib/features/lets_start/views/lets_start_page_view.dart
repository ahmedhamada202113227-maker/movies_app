import 'package:flutter/material.dart';
import 'package:movies_app/features/lets_start/widgets/lets_start_page_view_body.dart';

class LetsStartPageView extends StatelessWidget {
  const LetsStartPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: LetsStartPageViewBody()));
  }
}
