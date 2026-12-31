import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../../errors/custom_exception.dart';

abstract class FirebaseAuthServices {
  Future<User?> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      credential.user!.phoneNumber == phone;
      credential.user!.displayName == name;
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Error : error in ##--Firebase-Auth-Services--## ${e.toString()} && ${e.code}',
      );
      if (e.code == 'weak-password') {
        CustomException(message: 'The password provided is too weak');
      } else if (e.code == 'email-already-in-use') {
        CustomException(message: 'The account already exists for that email');
      }
    } catch (e) {
      log('Error : error in ##--Firebase-Auth-Services--## ${e.toString()}');
      CustomException(
        message: 'in ##--Firebase-Auth-Services--## there is an error , please try later',
      );
    }
    return null;
  }
}
