import 'package:auto_route/auto_route.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../../product/service/get_user_info.dart';

import '../../../../core/navigation/router.dart';
import '../../../../product/state/user_context.dart';
import '../../../../product/user/user_model.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final FirebaseAuth firebaseAuth;

  SplashCubit(this.firebaseAuth) : super(SplashInitial());

  Future<void> initialize(UserContext userContext, BuildContext context) async {
    userContext.saveAuth(firebaseAuth);
    userContext.listenAuth();

    if (checkUser()) {
      await saveUserToken(firebaseAuth.currentUser?.uid ?? '', userContext);
      await UserService().fetchUserInfos(uid: firebaseAuth.currentUser?.uid ?? '', context: context);
      emit(SplashNavigate(const BottomBarRoute()));
      return;
    } else {
      emit(SplashNavigate(const AuthRoute()));
    }
  }

  bool checkUser() => firebaseAuth.currentUser != null;

  Future<void> saveUserToken(String userId, UserContext userContext) async {
    final _user = await usersRef.doc(userId).get();
    userContext.saveUserModel(_user.data());
  }
}
