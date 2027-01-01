import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.userName,
    required super.userEmail,
    required super.userPassword,
    required super.userPhotoUrl,
  });

  factory UserModel.fromFirebaseAuth(User user) {
    return UserModel(
      userName: user.displayName ?? '',
      userEmail: user.email ?? '',
      userPassword: user.uid,
      userPhotoUrl: user.photoURL ?? '',
    );
  }
}
