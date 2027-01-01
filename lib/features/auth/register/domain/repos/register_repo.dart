import 'package:dartz/dartz.dart';
import 'package:movies_app/features/auth/register/domain/entities/user_entity.dart';

import '../../../../../core/errors/failure.dart';

abstract class RegisterRepo {
  Future<Either<Failure, UserEntity>> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String photoUrl,
  });
}
