import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:movies_app/features/auth/register/domain/entities/user_entity.dart';

import '../register/data/repos/register_repo_impl.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({required this.registerRepoImpl}) : super(RegisterInitial());
  final RegisterRepoImpl registerRepoImpl;

  Future<void> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    emit(RegisterLoading());
    var result = await registerRepoImpl.createNewAccount(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    result.fold(
      (failure) => emit(RegisterFailer(message: failure.massage)),
      (success) => emit(RegisterSuccess(user: success)),
    );
  }
}
