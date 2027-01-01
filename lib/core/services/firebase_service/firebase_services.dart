import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../../errors/custom_exception.dart';
import '../../errors/logger.dart';

class FirebaseAuthServices {
  Future<User> createNewAccount({
    required String name,
    required String email,
    required String password,
    required String photoUrl,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await credential.user!.updateDisplayName(name);
      await credential.user!.updatePhotoURL(photoUrl);
      // await credential.user!.updatePhoneNumber(
      //   PhoneAuthProvider.credential(verificationId: '', smsCode: ''),
      // );
      return credential.user!;
    } on FirebaseAuthException catch (e, stackTrace) {
      if (e.code == 'weak-password') {
        throw CustomException(message: 'The password provided is too weak');
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
          message: 'The account already exists for that email',
        );
      } else if (e.code == 'invalid-email') {
        throw CustomException(message: 'The email is invalid');
      } else if (e.code == 'operation-not-allowed') {
        throw CustomException(
          message: 'Operation not allowed. Please try again later',
        );
      } else if (e.code == 'too-many-requests') {
        throw CustomException(
          message: 'Too many requests. Please try again later',
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(
          message:
              'Network request failed. Please check your internet connection',
        );
      } else if (e.code == 'user-disabled') {
        throw CustomException(message: 'The user has been disabled');
      } else if (e.code == 'user-not-found') {
        throw CustomException(message: 'The user was not found');
      } else if (e.code == 'wrong-password') {
        throw CustomException(message: 'The password is incorrect');
      }
      appLogger.e(
        'FirebaseAuthException failed ${e.code}',
        error: e,
        stackTrace: stackTrace,
      );
    } catch (e, stackTrace) {
      appLogger.e(
        'FirebaseAuth Catch failed',
        error: e,
        stackTrace: stackTrace,
      );
      throw CustomException(
        message:
            'in ##--Firebase-Auth-Services--## there is an error , please try later && ${e.toString()}',
      );
    }
    appLogger.e('FirebaseAuth Other failed', stackTrace: StackTrace.current);
    throw CustomException(
      message: 'in ##--Firebase-Auth-Services--## there is an error , please try later',
    );
  }
}
