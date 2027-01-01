import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/services/service_locator.dart';
import 'package:movies_app/extensions/app_build_context_extension.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../manager/register_cubit.dart';
import '../../data/repos/register_repo_impl.dart';
import '../widgets/register_page_view_body.dart';

class RegisterPageView extends StatelessWidget {
  const RegisterPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final loginLogoAsset = context.appThemeProvider.themeMode.isDark
        ? Assets.icons.arrowBackIcon2
        : Assets.icons.arrowBackIcon2;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.appLocalizations!.register_title),
        leading: FittedBox(
          fit: .scaleDown,
          child: IconButton.outlined(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: loginLogoAsset.image(
              height: context.height * 0.04,
              width: context.width * 0.04,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              RegisterCubit(registerRepoImpl: getIt<RegisterRepoImpl>()),
          child: RegisterPageViewBody(),
        ),
      ),
    );
  }
}
