class TextConstants {
  static TextConstants? _instance;
  static TextConstants get instance {
    _instance ??= TextConstants._init();

    return _instance!;
  }

  TextConstants._init();

  final String loginPage = 'Giriş';
  final String homePage = 'Anasayfa';
  final String save = 'Kaydet';

  final String email = 'Email';
  final String password = 'Şifre';
  final String rePassword = 'Şifre (Tekrar)';
  final String register = 'Kayıt Ol';
  final String login = 'Giriş Yap';

  final String validateMailError = "Geçerli bir e-posta adresi giriniz.";
  final String validatePassword = "Geçerli bir şifre giriniz.";
  final String passwordAgainValidateError = 'Şifreler uyuşmuyor.';
}
