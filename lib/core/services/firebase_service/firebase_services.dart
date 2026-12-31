import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../../errors/custom_exception.dart';

abstract class FirebaseAuthServices {
  Future<User> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user!.updateDisplayName(name);
      await credential.user!.updatePhoneNumber(
        PhoneAuthProvider.credential(verificationId: '', smsCode: ''),
      );
      // return FirebaseAuth.instance.currentUser ?? user;
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Error : error in ##--Firebase-Auth-Services--## ${e.toString()} && ${e.code}',
      );
      if (e.code == 'weak-password') {
        throw CustomException(message: 'The password provided is too weak');
      } else if (e.code == 'email-already-in-use') {
        CustomException(message: 'The account already exists for that email');
      }
    } catch (e) {
      log('Error : error in ##--Firebase-Auth-Services--## ${e.toString()}');
      throw CustomException(
        message: 'in ##--Firebase-Auth-Services--## there is an error , please try later',
      );
    }
    log('Error : error in ##--Firebase-Auth-Services--##');
    throw CustomException(
      message: 'in ##--Firebase-Auth-Services--## there is an error , please try later',
    );
  }
}
