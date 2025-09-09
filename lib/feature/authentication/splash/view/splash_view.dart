import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/constants/image_constants.dart';
import '../../../../product/state/user_context.dart';
import '../cubit/splash_cubit.dart';

@RoutePage()
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SplashCubit>(
      create: (splashContext) =>
          SplashCubit(FirebaseAuth.instance)..initialize(splashContext.read<UserContext>(), context),
      child: BlocConsumer<SplashCubit, SplashState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is SplashNavigate) {
            context.router.replace(state.pageInfoRoute);
          }
          return Scaffold(
            backgroundColor: context.general.colorScheme.primary,
            body: Center(child: Lottie.asset(ImageConstants.instance.splashGif)),
          );
        },
      ),
    );
  }
}
