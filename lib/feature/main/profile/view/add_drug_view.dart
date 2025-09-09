import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import '../../../../core/constants/image_constants.dart';
import '../model/drug_model.dart';
import '../../../../product/service/get_user_info.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/utils/radius/general_radius.dart';
import '../../../../product/widget/text_form_fields.dart';
import '../../../../product/widget/elevated_circular_button.dart';
import '../../../../product/widget/select_datetime.dart';
import '../cubit/profile_cubit.dart';

@RoutePage()
class AddDrugView extends StatelessWidget {
  const AddDrugView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(),
      child: BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
        return Scaffold(
            backgroundColor: context.general.colorScheme.onSecondary,
            body: Container(
              height: context.sized.height,
              width: double.maxFinite,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: ExactAssetImage(ImageConstants.instance.blurredBackground),
                  fit: BoxFit.cover,
                ),
              ),
              child: ClipRRect(
                // make sure we apply clip it properly
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: ListView(
                    children: [
                      context.sized.emptySizedHeightBoxNormal,
                      Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                              onPressed: () {
                                context.route.navigation.pop();
                              },
                              icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF022C3C)))),
                      context.sized.emptySizedHeightBoxLow3x,
                      Container(
                        padding: const PagePadding.allNormal(),
                        margin: const PagePadding.allNormal(),
                        decoration: const BoxDecoration(borderRadius: GeneralRadius.allLow(), color: Colors.white),
                        child: Form(
                          key: context.read<ProfileCubit>().drugFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              context.sized.emptySizedHeightBoxLow,
                              Text('Kullandığınız ilacın adı nedir?',
                                  style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                              context.sized.emptySizedHeightBoxLow,
                              defaultTextField(context,
                                  controller: context.read<ProfileCubit>().drugNameController,
                                  icon: Icons.abc,
                                  text: 'İlaç Adı',
                                  type: TextInputType.text),
                              context.sized.emptySizedHeightBoxLow,
                              Text('Kullandığınız ilaç kaç mg?',
                                  style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                              context.sized.emptySizedHeightBoxLow,
                              defaultTextField(context,
                                  controller: context.read<ProfileCubit>().drugMgController,
                                  icon: Icons.g_mobiledata,
                                  text: 'Mg',
                                  type: TextInputType.number),
                              context.sized.emptySizedHeightBoxLow,
                              Text('İlacı günde kaç kez kullanacaksınız?',
                                  style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                              context.sized.emptySizedHeightBoxLow,
                              Padding(
                                padding: const PagePadding.verticalLowSymmetric(),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: const GeneralRadius.allLow(),
                                      boxShadow: [
                                        BoxShadow(
                                            blurRadius: 2, spreadRadius: 1, color: Colors.grey.withValues(alpha: 0.4))
                                      ]),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Bu kısım boş bırakılamaz.';
                                      }
                                      return null;
                                    },
                                    cursorColor: Theme.of(context).colorScheme.onSecondary,
                                    keyboardType: TextInputType.text,
                                    controller: context.read<ProfileCubit>().timesController,
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.timer_sharp, color: context.general.colorScheme.onSurface),
                                      hintText: 'Günlük Kullanım Sayısı',
                                      contentPadding: const EdgeInsets.all(10),
                                    ),
                                  ),
                                ),
                              ),
                              context.sized.emptySizedHeightBoxLow,
                              Text('Hangi saatte alacaksınız?',
                                  style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                              context.sized.emptySizedHeightBoxLow,
                              InkWell(
                                onTap: () {
                                  context.read<ProfileCubit>().selectTime(
                                        context,
                                        context.read<ProfileCubit>().timeController,
                                      );
                                },
                                child: defaultDateTime(context,
                                    controller: context.read<ProfileCubit>().timeController, icon: Icons.timer),
                              ),
                              context.sized.emptySizedHeightBoxLow3x,
                              Align(
                                alignment: Alignment.center,
                                child: CustomElevatedButton(
                                    title: 'Kaydet',
                                    buttonWidth: context.sized.width,
                                    icon: Icons.save,
                                    onPressed: () async {
                                      if (context.read<ProfileCubit>().drugFormKey.currentState!.validate()) {
                                        await UserService().addUserDrug(
                                            drugModel: DrugModel(
                                                drugTime: [DateTime.now().toString()],
                                                mg: int.parse(context.read<ProfileCubit>().drugMgController.text),
                                                drugName: context.read<ProfileCubit>().drugNameController.text),
                                            context: context);
                                        var result = await UserService().fetchUserInfos(
                                            uid: FirebaseAuth.instance.currentUser?.uid ?? '', context: context);

                                        context.route.navigation.pop(result);
                                      }
                                    },
                                    isWhite: false),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ));
      }),
    );
  }
}
