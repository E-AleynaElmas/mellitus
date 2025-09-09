part of '../auth_view.dart';

extension LoginView on AuthView {
  Widget loginView(BuildContext context) {
    return Padding(
      padding: const PagePadding.horizontalSymmetric(),
      child: ListView(
        shrinkWrap: true,
        children: [
          context.sized.emptySizedHeightBoxHigh,
          _welcomeText(context),
          context.sized.emptySizedHeightBoxHigh,
          Form(
            key: context.read<AuthCubit>().loginFormKey,
            child: Column(
              children: [
                emailTextField(context, controller: context.read<AuthCubit>().loginEmailController),
                context.sized.emptySizedHeightBoxLow,
                context.sized.emptySizedHeightBoxLow,
                passwordTextField(context,
                    text: TextConstants.instance.password,
                    controller: context.read<AuthCubit>().loginPasswordController,
                    viewModel: context.read<AuthCubit>(),
                    validate: null)
              ],
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: CustomTextButton(
                text: Text(
                  'Şifremi Unuttum',
                  style: context.general.textTheme.titleSmall?.copyWith(color: context.general.colorScheme.onSurface),
                ),
                onPressed: () async {}),
          ),
          context.sized.emptySizedHeightBoxNormal,
          CustomElevatedButton(
              title: TextConstants.instance.login,
              isWhite: false,
              onPressed: () async {
                Navigator.push(context, MaterialPageRoute(builder: ((context) {
                  return const LoadingAnimation();
                })));
                if (context.read<AuthCubit>().loginFormKey.currentState!.validate()) {
                  await context.read<AuthCubit>().loginCustom(
                      authModel: AuthModel(
                          email: context.read<AuthCubit>().loginEmailController.text,
                          password: context.read<AuthCubit>().loginPasswordController.text),
                      context: context);
                }
              }),
          context.sized.emptySizedHeightBoxHigh,
          context.sized.emptySizedHeightBoxHigh,
          context.sized.emptySizedHeightBoxNormal,
          _navigateSignup(context)
        ],
      ),
    );
  }

  Widget _navigateSignup(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Hesabınız yok mu?',
          style: context.general.textTheme.titleSmall?.copyWith(),
        ),
        CustomTextButton(
            text: Text(
              'Kaydol',
              style: context.general.textTheme.titleSmall
                  ?.copyWith(color: Colors.black, fontWeight: FontWeight.w700, fontStyle: FontStyle.italic),
            ),
            onPressed: () async {
              context.read<AuthCubit>().changeCurrentPage(AuthPage.signUp);
            }),
      ],
    );
  }

  Align _welcomeText(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Merhaba",
            style:
                Theme.of(context).textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          Text(
            " Hesabınıza giriş yapın",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(),
          ),
        ],
      ),
    );
  }
}
