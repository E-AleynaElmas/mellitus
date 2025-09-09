part of '../auth_view.dart';

extension SignUpInfoView on AuthView {
  Widget signUpInfoView(BuildContext context) {
    return Padding(
      padding: const PagePadding.horizontalSymmetric(),
      child: ListView(
        shrinkWrap: true,
        children: [
          context.sized.emptySizedHeightBoxLow3x,
          Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                  onPressed: () {
                    context.read<AuthCubit>().changeCurrentPage(AuthPage.signUp);
                  },
                  icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF022C3C)))),
          context.sized.emptySizedHeightBoxLow3x,
          Form(
              key: context.read<AuthCubit>().registerInfoFormKey,
              child: Column(
                children: [
                  defaultTextField(context,
                      controller: context.read<AuthCubit>().nameController,
                      icon: Icons.abc,
                      text: 'İsim - Soyisim',
                      type: TextInputType.text),
                  defaultTextField(context,
                      controller: context.read<AuthCubit>().ageController,
                      icon: Icons.cake,
                      text: 'Yaş',
                      type: TextInputType.number),
                  defaultTextField(context,
                      controller: context.read<AuthCubit>().heightController,
                      icon: Icons.height,
                      text: 'Boy (Örnek: 175)',
                      type: TextInputType.number),
                  defaultTextField(context,
                      controller: context.read<AuthCubit>().weightController,
                      icon: FontAwesomeIcons.weight,
                      text: 'Kilo (Örnek: 66,2)',
                      type: const TextInputType.numberWithOptions(decimal: true)),
                  CustomDropdown(
                      titleText: 'Cinsiyet',
                      onChanged: (data) {
                        context.read<AuthCubit>().gender = data;
                      },
                      icon: FontAwesomeIcons.venusMars,
                      iconSize: 16,
                      items: const ['Kadın', 'Erkek']),
                  CustomDropdown(
                      titleText: 'İçilecek Su Miktarı',
                      onChanged: (data) {
                        context.read<AuthCubit>().water = data;
                      },
                      icon: Icons.local_drink_sharp,
                      items: const ['1 lt', '1.5 lt', '2 lt', '2.5 lt', '3 lt', '3.5 lt', '4 lt']),
                  CustomDropdown(
                      titleText: 'Hedeflenen Adım Sayısı',
                      onChanged: (data) {
                        context.read<AuthCubit>().steps = data;
                      },
                      icon: Icons.directions_walk_rounded,
                      items: const [
                        3000,
                        4000,
                        5000,
                        6000,
                        7000,
                        8000,
                        9000,
                        10000,
                        11000,
                        12000,
                        13000,
                        14000,
                        15000
                      ]),
                  CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text("Acil durumda yakınıma haber verilsin."),
                      value: context.read<AuthCubit>().informRelation,
                      onChanged: (newValue) {
                        context.read<AuthCubit>().changeInformValue(newValue!);
                      },
                      controlAffinity: ListTileControlAffinity.leading),
                  Visibility(
                    visible: context.read<AuthCubit>().informRelation,
                    child: defaultTextField(context,
                        controller: context.read<AuthCubit>().relationPhoneController,
                        icon: Icons.phone,
                        text: 'Ulaşmak için telefon numarası',
                        type: TextInputType.text),
                  ),
                ],
              )),
          context.sized.emptySizedHeightBoxNormal,
          CustomElevatedButton(
              title: 'Devam Et',
              isWhite: true,
              icon: FontAwesomeIcons.angleDoubleRight,
              onPressed: () async {
                if (context.read<AuthCubit>().registerInfoFormKey.currentState!.validate()) {
                  context.read<AuthCubit>().changeCurrentPage(AuthPage.userPhoto);
                }
              }),
        ],
      ),
    );
  }
}
