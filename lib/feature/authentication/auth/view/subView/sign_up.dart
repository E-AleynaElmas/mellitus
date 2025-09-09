part of '../auth_view.dart';

extension SignUpView on AuthView {
  Widget signUpView(BuildContext context) {
    return Padding(
      padding: const PagePadding.horizontalSymmetric(),
      child: ListView(
        shrinkWrap: true,
        children: [
          context.sized.emptySizedHeightBoxHigh,
          context.sized.emptySizedHeightBoxLow3x,
          _welcomeTextSignUp(context),
          context.sized.emptySizedHeightBoxHigh,
          Form(
              key: context.read<AuthCubit>().registerFormKey,
              child: Column(
                children: [
                  emailTextField(context, controller: context.read<AuthCubit>().registerEmailController),
                  context.sized.emptySizedHeightBoxLow,
                  context.sized.emptySizedHeightBoxLow,
                  passwordTextField(context,
                      text: TextConstants.instance.password,
                      controller: context.read<AuthCubit>().registerPasswordController,
                      viewModel: context.read<AuthCubit>(),
                      validate: null),
                  context.sized.emptySizedHeightBoxLow,
                  context.sized.emptySizedHeightBoxLow,
                  passwordTextField(context,
                      text: TextConstants.instance.rePassword,
                      controller: context.read<AuthCubit>().registerRePasswordController,
                      viewModel: context.read<AuthCubit>(),
                      validate: (context.read<AuthCubit>().registerRePasswordController.text ==
                              context.read<AuthCubit>().registerPasswordController.text
                          ? null
                          : TextConstants.instance.passwordAgainValidateError)),
                ],
              )),
          context.sized.emptySizedHeightBoxNormal,
          CustomElevatedButton(
              title: TextConstants.instance.register,
              isWhite: false,
              onPressed: () async {
                if (context.read<AuthCubit>().registerFormKey.currentState!.validate()) {
                  context.read<AuthCubit>().changeCurrentPage(AuthPage.userInfo);
                }
              }),
          context.sized.emptySizedHeightBoxLow3x,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 60, height: 1, color: Colors.grey),
              context.sized.emptySizedHeightBoxLow,
              const Text('VEYA'),
              context.sized.emptySizedHeightBoxLow,
              Container(width: 60, height: 1, color: Colors.grey)
            ],
          ),
          context.sized.emptySizedHeightBoxLow3x,
          CustomElevatedButton(
              title: 'Google ile Kayıt Ol', isWhite: true, icon: FontAwesomeIcons.google, onPressed: () async {}),
          context.sized.emptySizedHeightBoxHigh,
          context.sized.emptySizedHeightBoxNormal,
          _navigateLogin(context)
        ],
      ),
    );
  }

  Align _welcomeTextSignUp(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        "Hesabınızı oluşturun",
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(),
      ),
    );
  }

  Widget _navigateLogin(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Zaten hesabınız var mı?',
          style: context.general.textTheme.titleSmall?.copyWith(),
        ),
        CustomTextButton(
            text: Text(
              ' Giriş yap',
              style: context.general.textTheme.titleSmall
                  ?.copyWith(color: Colors.black, fontWeight: FontWeight.w700, fontStyle: FontStyle.italic),
            ),
            onPressed: () async {
              context.read<AuthCubit>().changeCurrentPage(AuthPage.login);
            })
      ],
    );
  }
}
