class ImageConstants {
  static ImageConstants? _instance;
  static ImageConstants get instance {
    _instance ??= ImageConstants._init();

    return _instance!;
  }

  ImageConstants._init();

  final String splashGif = 'assets/lottie/splash.json';
  final String appLogo = 'assets/icon/mellitusLogo.png';
  final String diabetes = 'assets/icon/diabetes.png';
  final String contour = 'assets/icon/contour.png';
  final String manuel = 'assets/icon/hand.png';
  final String blurredBackground = 'assets/icon/blured_background.jpeg';

  final String loadingLottie = 'assets/lottie/loading_animation.json';
  final String bluetoothLottie = 'assets/lottie/bluetooth.json';
  final String checkedLottie = 'assets/lottie/successful-check.json';
  final String drugLottie = 'assets/lottie/no_drug.json';
  final String noDoctorLottie = 'assets/lottie/no_doctor.json';

  final String defaultUser = 'assets/icon/default_user.jpeg';
  final String defaultDoctor = 'assets/icon/doctor_default.png';
}
