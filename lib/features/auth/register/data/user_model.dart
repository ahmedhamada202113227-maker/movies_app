import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/auth/register/domin/entites/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.userName,
    required super.userEmail,
    required super.userPassword,
    required super.userPhone,
  });

  factory UserModel.fromJson(User user) {
    return UserModel(
      userName: user.displayName ?? '',
      userEmail: user.email ?? '',
      userPassword: user.uid,
      userPhone: user.phoneNumber ?? '',
    );
  }
}
