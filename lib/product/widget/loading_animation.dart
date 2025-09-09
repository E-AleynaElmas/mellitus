import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/constants/image_constants.dart';

class LoadingAnimation extends StatelessWidget {
  const LoadingAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset(ImageConstants.instance.loadingLottie),
      ),
    );
  }
}
