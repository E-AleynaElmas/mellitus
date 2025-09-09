import 'package:auto_route/auto_route.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kartal/kartal.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';
import '../cubit/dashboard_cubit.dart';
import '../../../../product/mixin/calculate_daily_goal.dart';
import '../../../../product/service/user_state.dart';

import '../../../../product/widget/loading_animation.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/router.dart';
import '../../../../product/mixin/date_mixin.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/utils/radius/general_radius.dart';
import '../../../authentication/service/auth_service.dart';

part './subView/line_chart_widget.dart';
part './subView/bar_chart_widget.dart';

@RoutePage()
class DashboardView extends StatelessWidget with DateMixin, CalculateDailyGoals {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit(),
      child: BlocConsumer<DashboardCubit, DashboardState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is DashboardInitial) {
              context.read<DashboardCubit>().fetchHealthDatas(context);
              return const LoadingAnimation();
            } else {
              return Scaffold(
                  body: Padding(
                padding: const PagePadding.horizontalSymmetric(),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      context.sized.emptySizedHeightBoxNormal,
                      context.sized.emptySizedHeightBoxLow,
                      _dashboardWelcomeCard(context),
                      context.sized.emptySizedHeightBoxLow3x,
                      _blueInformationCard(context),
                      context.sized.emptySizedHeightBoxLow3x,
                      context.sized.emptySizedHeightBoxLow,
                      Text(" Grafikler",
                          style: context.general.textTheme.headlineLarge
                              ?.copyWith(letterSpacing: 0.5, color: Colors.black.withValues(alpha: 0.8))),
                      context.sized.emptySizedHeightBoxLow,
                      context.sized.emptySizedHeightBoxLow,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          //grafikler
                          _graphicContainer(context, lineChartStep(context, context.read<DashboardCubit>())),
                          _graphicContainer(context, barChartSleep(context, context.read<DashboardCubit>())),
                        ],
                      ),
                      context.sized.emptySizedHeightBoxLow,
                      context.sized.emptySizedHeightBoxLow,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _graphicContainer(context, _waterChild(context)),
                          _graphicContainer(context, _activityChild(context)),
                        ],
                      ),
                    ],
                  ),
                ),
              ));
            }
          }),
    );
  }

  Widget _activityChild(BuildContext context) {
    return Padding(
      padding: const PagePadding.all(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Kalori', style: context.general.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(borderRadius: const GeneralRadius.allLow(), color: Colors.orange.shade100),
                  child: const Icon(FontAwesomeIcons.fire, color: Colors.orange, size: 20)),
            ],
          ),
          context.sized.emptySizedHeightBoxLow3x,
          context.sized.emptySizedHeightBoxLow,
          SizedBox(
            height: 10,
            width: context.sized.width * .25,
            child: LinearProgressIndicator(
                value: (context.read<DashboardCubit>().stepData.values.isNotEmpty
                        ? context.read<DashboardCubit>().stepData.values.last * 0.05
                        : 0) /
                    dailyTotalCalorie(context),
                color: Colors.orange,
                backgroundColor: context.general.colorScheme.onSurface.withValues(alpha: 0.3)),
          ),
          context.sized.emptySizedHeightBoxLow3x,
          RichText(
              text: TextSpan(children: [
            TextSpan(
                text: context.read<DashboardCubit>().stepData.values.isNotEmpty
                    ? (context.read<DashboardCubit>().stepData.values.last * 0.05).toStringAsFixed(2)
                    : '0',
                style: context.general.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            TextSpan(text: ' kcal', style: context.general.textTheme.titleLarge),
          ])),
        ],
      ),
    );
  }

  Widget _waterChild(BuildContext context) {
    return InkWell(
      onTap: () async {
        await showMenu(
          context: context,
          position: const RelativeRect.fromLTRB(100, 550, 105, 630),
          items: [
            popUpCustomItem(context, '100 ml'),
            popUpCustomItem(context, '200 ml'),
            popUpCustomItem(context, '500 ml'),
          ],
          elevation: 8.0,
        );
      },
      child: Padding(
        padding: const PagePadding.all(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Su', style: context.general.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(borderRadius: const GeneralRadius.allLow(), color: Colors.blue.shade100),
                    child: const Icon(Icons.local_drink_sharp, color: Colors.blue, size: 20)),
              ],
            ),
            context.sized.emptySizedHeightBoxLow,
            context.sized.emptySizedHeightBoxLow,
            SizedBox(
              height: 40,
              width: 40,
              child: LiquidCircularProgressIndicator(
                  value: calculateWaterPercentage(context, context.watch<DashboardCubit>().water),
                  valueColor: const AlwaysStoppedAnimation(Colors.blue),
                  backgroundColor: Colors.white,
                  borderColor: Colors.blue,
                  borderWidth: 3.0),
            ),
            context.sized.emptySizedHeightBoxLow,
            context.sized.emptySizedHeightBoxLow,
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: context.watch<DashboardCubit>().water.toStringAsFixed(1),
                  style: context.general.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
              TextSpan(text: ' lt', style: context.general.textTheme.titleLarge),
            ])),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<int> popUpCustomItem(BuildContext context, String text) {
    return PopupMenuItem(
      onTap: () {
        context.read<DashboardCubit>().addDailyWaterAmount(double.parse(text.toString().split(' ')[0]));
      },
      value: 3,
      child: Row(
        children: [
          const Icon(Icons.egg_rounded, color: Colors.blue),
          context.sized.emptySizedHeightBoxLow,
          Text(text),
        ],
      ),
    );
  }

  SizedBox _graphicContainer(BuildContext context, Widget widget) {
    return SizedBox(
      width: context.sized.width * .43,
      height: context.sized.width * .5,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: SizedBox(width: context.sized.width * 0.35, child: widget),
      ),
    );
  }

  Row _dashboardWelcomeCard(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(
              height: 70,
              width: 70,
              child: ClipRRect(
                borderRadius: const GeneralRadius.allNormal(),
                child: Provider.of<UserProvider>(context, listen: false).currentUser?.photoUrl == ''
                    ? Image.asset('assets/icon/default_user.jpeg')
                    : Image.network(Provider.of<UserProvider>(context, listen: false).currentUser?.photoUrl ?? '',
                        fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  readTimestamp(DateTime.now()),
                  style: context.general.textTheme.titleLarge
                      ?.copyWith(color: context.general.colorScheme.onSurface, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Text(
                  'Hey, ' +
                      (Provider.of<UserProvider>(context, listen: false).currentUser?.name?.split(' ')[0] ?? '') +
                      '!',
                  style: context.general.textTheme.headlineLarge
                      ?.copyWith(letterSpacing: 0.5, color: Colors.black.withValues(alpha: 0.8)),
                )
              ],
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              AuthService().signOutUser();
              context.router.replace(const AuthRoute());
            },
            child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(borderRadius: const GeneralRadius.allLow(), color: Colors.grey.shade100),
                child: const Icon(FontAwesomeIcons.signOutAlt, color: Colors.grey, size: 20)),
          ),
        ),
      ],
    );
  }

  Container _blueInformationCard(BuildContext context) {
    return Container(
      height: 150,
      width: context.sized.width,
      decoration:
          BoxDecoration(color: context.general.colorScheme.onSecondary, borderRadius: const GeneralRadius.allNormal()),
      child: Row(
        children: [
          Padding(
            padding: const PagePadding.all(),
            child: SizedBox(
              width: context.sized.width * .45,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                context.sized.emptySizedHeightBoxLow,
                Text(
                  context.read<DashboardCubit>().info?.id.toString() ?? 'Tip 1 Diyabet',
                  style: context.general.textTheme.titleLarge
                      ?.copyWith(color: context.general.colorScheme.onPrimary, fontWeight: FontWeight.w800),
                ),
                context.sized.emptySizedHeightBoxLow3x,
                _navigateDiabetInfosButton(context),
              ]),
            ),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset('assets/icon/medical.png', width: context.sized.width * 0.3)),
        ],
      ),
    );
  }

  Widget _navigateDiabetInfosButton(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () async {
            await context.router.push(DiabetInformationsDetailRoute(
                title: context.read<DashboardCubit>().info.id.toString(),
                details: context.read<DashboardCubit>().info.data().details));
          },
          child: Text(
            'Daha fazla öğren',
            style: context.general.textTheme.titleMedium
                ?.copyWith(color: context.general.colorScheme.onPrimary, fontWeight: FontWeight.w600),
          ),
        ),
        context.sized.emptySizedHeightBoxLow3x,
        Icon(
          FontAwesomeIcons.chevronCircleRight,
          color: context.general.colorScheme.onPrimary,
        ),
      ],
    );
  }
}
