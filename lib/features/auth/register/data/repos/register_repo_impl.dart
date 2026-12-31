import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/custom_exception.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/register/data/models/user_model.dart';
import 'package:movies_app/features/auth/register/domain/entities/user_entity.dart';
import 'package:movies_app/features/auth/register/domain/repos/register_repo.dart';

import '../../../../../core/services/firebase_service/firebase_services.dart';

class RegisterRepoImpl extends RegisterRepo {
  final FirebaseAuthServices firebaseAuthServices;
  RegisterRepoImpl({required this.firebaseAuthServices});

  @override
  Future<Either<Failure, UserEntity>> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      var user = await firebaseAuthServices.createNewAccount(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      return right(UserModel.fromFirebaseAuth(user));
    } on CustomException catch (e) {
      log('Error : error in ##--Register-Repo-Impl--## ${e.toString()}');
      return left(
        ServerFailure(
          massage: 'in ##--Register-Repo-Impl--## there is an error , please try later',
        ),
      );
    } catch (e) {
      log('Error : error in ##--Register-Repo-Impl--## ${e.toString()}');
      return left(
        ServerFailure(
          massage: 'in ##--Register-Repo-Impl--## there is an error , please try later',
        ),
      );
    }
  }
}
