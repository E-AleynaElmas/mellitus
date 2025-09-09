import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kartal/kartal.dart';
import '../../../../product/widget/loading_animation.dart';

import '../../../../core/constants/text_constants.dart';
import '../../../../product/utils/add_images_sheet.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/widget/custom_dropdown.dart';
import '../../../../product/widget/custom_text_button.dart';
import '../../../../product/widget/elevated_circular_button.dart';
import '../../../../product/widget/profile_circle_avatar.dart';
import '../../../../product/widget/text_form_fields.dart';
import '../cubit/auth_cubit.dart';
import '../model/auth_model.dart';
part './subView/login.dart';
part 'subView/sign_up.dart';
part 'subView/sign_up_info.dart';
part 'subView/sign_up_photo.dart';

enum AuthPage { login, signUp, forgotPassword, userInfo, userPhoto }

@RoutePage()
class AuthView extends StatelessWidget {
  const AuthView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Scaffold(
              resizeToAvoidBottomInset: false,
              body: Stack(
                fit: StackFit.expand,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: SvgPicture.asset("assets/svg/auth_bg.svg",
                        height: MediaQuery.of(context).size.height, width: MediaQuery.of(context).size.width),
                  ),
                  _drawBody(context.read<AuthCubit>().pages, context)
                ],
              ),
            );
          }),
    );
  }

  Widget _drawBody(AuthPage page, BuildContext context) {
    switch (page) {
      case AuthPage.login:
        return loginView(context);
      case AuthPage.signUp:
        return signUpView(context);
      case AuthPage.forgotPassword:
        return const Scaffold();
      case AuthPage.userInfo:
        return signUpInfoView(context);
      case AuthPage.userPhoto:
        return signUpPhotoView(context);
    }
  }
}
