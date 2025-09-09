import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/navigation/router.dart';
import '../../../../product/model/enums/photo_pick.dart';
import '../../../../product/service/get_user_info.dart';
import '../../../../product/user/user_model.dart';
import '../../../main/dashboard/model/health_model.dart';
import '../../../main/dashboard/service/firebase_health_operations.dart';
import '../../service/auth_service.dart';
import '../model/auth_model.dart';
import '../view/auth_view.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  AuthPage pages = AuthPage.login;
  final AuthService authService = AuthService();
  //login controller
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  //register controller
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController registerPasswordController = TextEditingController();
  final TextEditingController registerRePasswordController = TextEditingController();
  //register info variable
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController relationPhoneController = TextEditingController(text: '+90');

  String gender = 'Kadın';
  String water = '2 lt';
  int steps = 5000;
  bool informRelation = true;

  String photoUrl = '';

  //form keys
  final registerInfoFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final loginFormKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  XFile? currentImage;
  Future<bool?> loginCustom({required AuthModel authModel, required BuildContext context}) async {
    final response = await authService.customSignIn(
        loginModel: AuthModel(email: authModel.email, password: authModel.password), context: context);
    if (response != null) {
      await UserService().fetchUserInfos(uid: FirebaseAuth.instance.currentUser?.uid ?? '', context: context);

      context.router.replace(const BottomBarRoute());

      emit(LoginComplete(response));
      return true;
    }
    return null;
  }

  Future<bool?> registerCustom({required AuthModel authModel, required BuildContext context}) async {
    final response =
        await authService.customSignUp(AuthModel(email: authModel.email, password: authModel.password), context);
    if (response != null) {
      await _addUserToDatabase(authModel, response, context);
      FirebaseHealthService()
          .setHealthValues(healthModelList: [HealthModel(0, DateTime.now())], context: context, type: 'sleep');
      FirebaseHealthService()
          .setHealthValues(healthModelList: [HealthModel(0, DateTime.now())], context: context, type: 'step');
      Future.delayed(const Duration(seconds: 5));
      context.router.replace(const BottomBarRoute());

      emit(SignupComplete(response));
      return true;
    }
    return null;
  }

  Future<void> _addUserToDatabase(AuthModel model, UserCredential credential, BuildContext context) async {
    if (currentImage != null) {
      photoUrl = await AuthService().uploadImage(File(currentImage!.path), credential.user?.uid ?? '');
    }
    await usersRef.doc(credential.user?.uid).set(UserModel.fromRegister(
        model,
        credential.user?.uid ?? '',
        nameController.text,
        photoUrl,
        gender,
        int.parse(ageController.text),
        int.parse(heightController.text),
        double.parse(weightController.text.replaceAll(RegExp(r','), '.')),
        double.parse(water.split(' ')[0]),
        steps,
        informRelation ? relationPhoneController.text : ''));

    await UserService().fetchUserInfos(uid: FirebaseAuth.instance.currentUser?.uid ?? '', context: context);
  }

  void changeCurrentPage(AuthPage page) {
    pages = page;
    emit(AuthPageChanged());
  }

  void changeInformValue(bool value) {
    informRelation = value;
    emit(InformRelationState());
  }

  Future<void> pickerSelect(PickPhotos pickType) async {
    switch (pickType) {
      case PickPhotos.camera:
        currentImage = await _picker.pickImage(source: ImageSource.camera);
        emit(SignupPhotoUpdated());
        break;
      case PickPhotos.gallery:
        currentImage = await _picker.pickImage(source: ImageSource.gallery);
        emit(SignupPhotoUpdated());
        break;
    }
  }
}
