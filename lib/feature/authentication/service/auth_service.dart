import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import '../auth/model/auth_model.dart';

import '../../../product/widget/toast_message.dart';

class AuthService {
  final storage = FirebaseStorage.instance;

  Future<UserCredential?> customSignIn({required AuthModel loginModel, required BuildContext context}) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: loginModel.email, password: loginModel.password);
      return credential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        CallMessage.callToastMessage(text: 'No user found for that email.', context: context);
        return null;
      } else if (e.code == 'wrong-password') {
        CallMessage.callToastMessage(text: 'Wrong password provided for that user.', context: context);
        return null;
      } else {
        return null;
      }
    }
  }

  Future<void> signOutUser() async {
    await FirebaseAuth.instance.signOut();
  }

  Future<UserCredential?> customSignUp(AuthModel registerModel, BuildContext context) async {
    try {
      var _auth = FirebaseAuth.instance;
      final credential =
          await _auth.createUserWithEmailAndPassword(email: registerModel.email, password: registerModel.password);
      return credential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        CallMessage.callToastMessage(text: 'The password provided is too weak.', context: context);
        return null;
      } else if (e.code == 'email-already-in-use') {
        CallMessage.callToastMessage(text: 'The account already exists for that email.', context: context);
        return null;
      } else {
        return null;
      }
    }
  }

  Future<String> uploadImage(File imageFile, String id) async {
    UploadTask _uploadTask = FirebaseStorage.instance.ref().child("UserPhotos/user_$id.jpg").putFile(imageFile);
    TaskSnapshot snapshot = await _uploadTask;
    String photoUrl = await snapshot.ref.getDownloadURL();
    return photoUrl;
  }

  
}
