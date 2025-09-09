import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mellitus/feature/main/chat/model/message_init_model.dart';
import 'package:mellitus/feature/main/diabetInformations/view/diabet_infos_list.dart';

import '../../feature/authentication/splash/view/splash_view.dart';
import '../../feature/authentication/auth/view/auth_view.dart';
import '../../feature/main/dashboard/view/dashboard_view.dart';
import '../../feature/main/bottomBar/bottom_bar_view.dart';
import '../../feature/main/profile/view/profile_view.dart';
import '../../feature/main/measurement/view/measurement_view.dart';
import '../../feature/main/diabetInformations/view/diabet_infos_details.dart';
import '../../feature/main/measurement/view/bluetooth_view.dart';
import '../../feature/main/measurement/view/manual_measurement_view.dart';
import '../../feature/main/profile/view/add_drug_view.dart';
import '../../feature/main/chat/view/chat_view.dart';
import '../../feature/main/chat/view/chat_list_view.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'View,Route')
class AppRouter extends RootStackRouter {
  AppRouter();

  @override
  List<AutoRoute> get routes => [
        // initial
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(page: DashboardRoute.page),
        AutoRoute(page: BottomBarRoute.page),
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: MeasurementRoute.page),
        AutoRoute(page: DiabetInformationsDetailRoute.page),
        AutoRoute(page: AuthRoute.page),
        AutoRoute(page: BluetoothRoute.page),
        AutoRoute(page: ManualMeasurementRoute.page),
        AutoRoute(page: AddDrugRoute.page),
        AutoRoute(page: ChatPageRoute.page),
        AutoRoute(page: ChatListPageRoute.page),
      ];
}
