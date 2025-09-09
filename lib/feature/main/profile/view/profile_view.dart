import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kartal/kartal.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/navigation/router.dart';
import '../cubit/profile_cubit.dart';
import '../../../../product/widget/profile_circle_avatar.dart';
import '../../../../core/constants/image_constants.dart';
import '../../../../product/utils/radius/general_radius.dart';
import 'package:provider/provider.dart';
import '../../../../product/mixin/calculate_bMi_mixin.dart';
import '../../../../product/service/user_state.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../pdf_api.dart';
import '../pdf_paragraph_api.dart';

@RoutePage()
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> with CalculateBMI {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(),
      child: BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              Column(children: [_turquoiseCardProfile(context), _underTabsProfile(context)]),
              _positionedWhiteCard(context)
            ],
          ),
        );
      }),
    );
  }

  Container _turquoiseCardProfile(BuildContext context) {
    return Container(
      height: context.sized.height * .33,
      decoration: BoxDecoration(
        gradient:
            LinearGradient(colors: [const Color.fromARGB(255, 120, 217, 220), context.general.colorScheme.onSecondary]),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20.0, top: 30),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Row(
              children: [
                Container(
                  width: 80.0,
                  height: 80.0,
                  decoration: BoxDecoration(
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .1), blurRadius: 8, spreadRadius: 3)],
                    border: Border.all(width: 1.5, color: Colors.white),
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                  child: ProfileCircleAvatar(
                    backgroundImage: Provider.of<UserProvider>(context, listen: false).currentUser?.photoUrl != ''
                        ? NetworkImage(Provider.of<UserProvider>(context, listen: false).currentUser?.photoUrl ?? '')
                        : null,
                    child: const SizedBox(),
                  ),
                ),
                context.sized.emptySizedWidthBoxNormal,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(Provider.of<UserProvider>(context, listen: false).currentUser?.name ?? '',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white)),
                    context.sized.emptySizedHeightBoxLow,
                    context.sized.emptySizedHeightBoxLow,
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, color: Colors.white),
                        context.sized.emptySizedHeightBoxLow,
                        Text(
                          'İstanbul, Ataşehir',
                          style: context.general.textTheme.titleLarge?.copyWith(
                              color: context.general.colorScheme.onPrimary,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0),
                        )
                      ],
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Expanded _underTabsProfile(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Colors.grey.shade100,
        child: ListView(
          padding: const EdgeInsets.only(top: 105),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const Text(
              "İşlemler ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            context.sized.emptySizedHeightBoxLow,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () async {
                    final pdfFile = await PdfParagraphApi.generate(context);
                    PdfApi.openFile(pdfFile);
                  },
                  child: _buildActivityButton(
                      Icons.picture_as_pdf, "Pdf Oluştur", Colors.blue.withValues(alpha: 0.2), const Color(0XFF01579B)),
                ),
                InkWell(
                  onTap: () {
                    context.router.navigate(const AddDrugRoute());
                  },
                  child: _buildActivityButton(Icons.add_box_sharp, "İlaç Ekle",
                      Colors.cyanAccent.withValues(alpha: 0.2), const Color(0XFF0097A7)),
                ),
                InkWell(
                  onTap: () {
                    context.read<ProfileCubit>().share(context);
                  },
                  child: _buildActivityButton(
                      Icons.emergency,
                      "Yakınıma Bildir",
                      context.general.colorScheme.onError.withValues(alpha: 0.2),
                      context.general.colorScheme.onError.withValues(alpha: 0.8)),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Text("Kullanılan İlaçlar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
            context.sized.emptySizedHeightBoxLow,
            context.sized.emptySizedHeightBoxLow,
            Provider.of<UserProvider>(context).currentUser!.usedDrags!.isNotEmpty
                ? ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: Provider.of<UserProvider>(context).currentUser?.usedDrags?.length,
                    shrinkWrap: true,
                    itemBuilder: ((context, index) {
                      return Padding(
                        padding: const PagePadding.verticalVeryLowSymmetric(),
                        child: _buildMedicineCard(
                            Provider.of<UserProvider>(context).currentUser?.usedDrags?[index].drugName ?? '',
                            Provider.of<UserProvider>(context).currentUser?.usedDrags?[index].mg ?? 0,
                            20),
                      );
                    }))
                : Center(
                    child: Column(
                      children: [
                        Lottie.asset(ImageConstants.instance.drugLottie,
                            height: context.sized.height * .2, animate: true),
                        Text('Henüz ilaç eklemediniz.', style: context.general.textTheme.titleLarge),
                      ],
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Positioned _positionedWhiteCard(BuildContext context) {
    return Positioned(
      top: context.sized.height * 0.21,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
        width: MediaQuery.of(context).size.width * 0.85,
        height: context.sized.height * 0.215,
        decoration: BoxDecoration(
            color: context.general.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                  color: context.general.colorScheme.onSurface.withValues(alpha: .1),
                  blurRadius: 1,
                  spreadRadius: 1,
                  offset: const Offset(0, 1))
            ],
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(50))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _userInfosColumn(context,
                    title: 'Yaş',
                    value: Provider.of<UserProvider>(context, listen: false).currentUser?.age.toString() ?? ''),
                Container(width: 1, height: 50, color: Colors.grey),
                _userInfosColumn(context,
                    title: 'Boy',
                    value: Provider.of<UserProvider>(context, listen: false).currentUser?.height.toString() ?? ''),
                Container(width: 1, height: 50, color: Colors.grey),
                _userInfosColumn(context,
                    title: 'Kilo',
                    value: Provider.of<UserProvider>(context, listen: false).currentUser?.weight.toString() ?? ''),
              ],
            ),
            context.sized.emptySizedHeightBoxLow,
            context.sized.emptySizedHeightBoxLow,
            Text(
              'Günlük almanız gereken kalori: ${calculateDailyCalories(context)} kcal',
              style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
            ),
            context.sized.emptySizedHeightBoxLow,
            Text(
              'Vücut kitle endeksiniz: ${findBMIValue(Provider.of<UserProvider>(context, listen: false).currentUser?.weight, Provider.of<UserProvider>(context, listen: false).currentUser?.height)}',
              style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
            ),
            context.sized.emptySizedHeightBoxLow,
            Text(
              bmiMessage(Provider.of<UserProvider>(context, listen: false).currentUser?.weight,
                  Provider.of<UserProvider>(context, listen: false).currentUser?.height),
              style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
            ),
            context.sized.emptySizedHeightBoxLow,
            Text(
              'Olmanız gereken ideal kilo: ${findIdealWeight(Provider.of<UserProvider>(context, listen: false).currentUser?.weight, Provider.of<UserProvider>(context, listen: false).currentUser?.height)}',
              style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Container _buildMedicineCard(String title, int amount, int percentage) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      height: 80,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(FontAwesomeIcons.capsules, color: context.general.colorScheme.onSecondary, size: 18),
                  context.sized.emptySizedHeightBoxLow3x,
                  Text(title,
                      style: context.general.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.3)),
                ],
              ),
              Row(
                children: [
                  Text("$amount mg",
                      style: context.general.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  context.sized.emptySizedHeightBoxLow3x,
                  Text("($percentage%)",
                      style: context.general.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600, color: context.general.colorScheme.onSurface))
                ],
              )
            ],
          ),
          context.sized.emptySizedHeightBoxLow,
          context.sized.emptySizedHeightBoxLow,
          LinearProgressIndicator(
              value: 0.2,
              color: context.general.colorScheme.onSecondary,
              backgroundColor: context.general.colorScheme.onSurface.withValues(alpha: 0.3)),
        ],
      ),
    );
  }

  Widget _buildActivityButton(IconData icon, String title, Color backgroundColor, Color iconColor) {
    return Container(
      margin: const EdgeInsets.all(10),
      height: 90,
      width: 90,
      decoration: BoxDecoration(color: backgroundColor, borderRadius: const GeneralRadius.allLow()),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor),
          context.sized.emptySizedHeightBoxLow,
          Text(title, style: context.general.textTheme.titleSmall?.copyWith(fontSize: 11))
        ],
      ),
    );
  }

  Column _userInfosColumn(BuildContext context, {required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title,
            style: context.general.textTheme.titleSmall
                ?.copyWith(color: context.general.colorScheme.onSurface, fontSize: 13)),
        Text(value, style: context.general.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700))
      ],
    );
  }
}
