part of '../auth_view.dart';

extension SignUpPhotoView on AuthView {
  Widget signUpPhotoView(BuildContext context) {
    return Padding(
      padding: const PagePadding.horizontalSymmetric(),
      child: Column(
        children: [
          context.sized.emptySizedHeightBoxHigh,
          Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                  onPressed: () {
                    context.read<AuthCubit>().changeCurrentPage(AuthPage.userInfo);
                  },
                  icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF022C3C)))),
          context.sized.emptySizedHeightBoxNormal,
          Stack(
            children: [
              ProfileCircleAvatar(
                backgroundImage: context.read<AuthCubit>().currentImage != null
                    ? FileImage(File(context.read<AuthCubit>().currentImage!.path))
                    : null,
                child: const SizedBox(),
              ),
              Positioned(
                  bottom: 30,
                  left: 110,
                  child: IconButton(
                    onPressed: () {
                      AddImagesSheet(context).show((value) async {
                        context.read<AuthCubit>().pickerSelect(value);
                      });
                    },
                    icon: Icon(
                      Icons.add,
                      color: const Color(0xFF2C8D8D),
                      size: context.sized.dynamicWidth(0.15),
                    ),
                  ))
            ],
          ),
          context.sized.emptySizedHeightBoxNormal,
          _welcomeTextPhotoPage(context),
          // _customDivider(context),
          // context.sized.emptySizedHeightBoxLow,
          // SizedBox(
          //   height: 100,
          //   child: ListView.builder(
          //     scrollDirection: Axis.horizontal,
          //     shrinkWrap: true,
          //     physics: const NeverScrollableScrollPhysics(),
          //     itemCount: 3,
          //     itemBuilder: (context, index) {
          //       return Container(
          //         margin: const PagePadding.horizontalLowSymmetric(),
          //         width: context.sized.width * 0.2,
          //         color: Colors.red,
          //       );
          //     },
          //   ),
          // ),
          context.sized.emptySizedHeightBoxNormal,
          context.sized.emptySizedHeightBoxLow,
          CustomElevatedButton(
              title: 'Hesabımı Oluştur',
              isWhite: true,
              onPressed: () async {
                Navigator.push(context, MaterialPageRoute(builder: ((context) {
                  return const LoadingAnimation();
                })));
                await context.read<AuthCubit>().registerCustom(
                    authModel: AuthModel(
                        email: context.read<AuthCubit>().registerEmailController.text,
                        password: context.read<AuthCubit>().registerPasswordController.text),
                    context: context);
              }),
        ],
      ),
    );
  }

  Align _welcomeTextPhotoPage(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        children: [
          Text(
            "Profilinizi tamamlamak için fotoğraf ekleyin. İsterseniz fotoğraf eklemeden de devam edebilirsiniz.",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          context.sized.emptySizedHeightBoxLow,
          Text(
            "Kendi fotoğrafınızı kullanmak için yukarıdaki artı butonuna basabilirsiniz.",
            style: Theme.of(context)
                .textTheme
                .titleSmall!
                .copyWith(color: context.general.colorScheme.onSurface, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
