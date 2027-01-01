import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';
import '../../../../../shared/custom_text_button.dart';
import '../../../manager/register_cubit.dart';

class CreateAccountButtonBlocBuilder extends StatefulWidget {
  const CreateAccountButtonBlocBuilder({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.assetsAvatarList,
    required this.selectedAvatarIndex,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;

  final TextEditingController emailController;

  final TextEditingController passwordController;

  final TextEditingController confirmPasswordController;

  final List<AssetGenImage> assetsAvatarList;

  final int selectedAvatarIndex;

  @override
  State<CreateAccountButtonBlocBuilder> createState() =>
      _CreateAccountButtonBlocBuilderState();
}

class _CreateAccountButtonBlocBuilderState
    extends State<CreateAccountButtonBlocBuilder> {
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  String get selectedAvatarPhotoUrl =>
      widget.assetsAvatarList[widget.selectedAvatarIndex].path;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final isLoading = state is RegisterLoading;
        {
          return AbsorbPointer(
            absorbing: isLoading,
            child: Opacity(
              opacity: isLoading ? 0.6 : 1,
              child: CustomTextButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (widget.formKey.currentState!.validate()) {
                          widget.formKey.currentState!.save();
                          context.read<RegisterCubit>().createNewAccount(
                            name: widget.nameController.text,
                            email: widget.emailController.text,
                            password: widget.passwordController.text,
                            photoUrl: selectedAvatarPhotoUrl,
                          );
                        } else {
                          setState(() {
                            autoValidateMode = AutovalidateMode.always;
                          });
                        }
                      },
                txt: isLoading
                    ? 'loading...'
                    : context.appLocalizations!.register_button,
              ),
            ),
          );
        }
      },
    );
  }
}
