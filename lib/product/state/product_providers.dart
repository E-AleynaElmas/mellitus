import 'package:flutter/cupertino.dart';
import '../../feature/main/profile/cubit/profile_cubit.dart';
import '../../feature/main/dashboard/cubit/dashboard_cubit.dart';
import '../../feature/main/measurement/cubit/measurement_cubit.dart';
import '../../feature/main/diabetInformations/cubit/diabet_infos_cubit.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../service/user_state.dart';
import 'firebase_user_context.dart';
import 'user_context.dart';

@immutable
class ProductProvider {
  late final List<SingleChildWidget> provider;

  ProductProvider() {
    provider = [..._independentServices];
  }

  final List<SingleChildWidget> _independentServices = [
    Provider<ProfileCubit>(create: (_) => ProfileCubit()),
    Provider<DiabetInfosCubit>(create: (_) => DiabetInfosCubit()),
    Provider<DashboardCubit>(create: (_) => DashboardCubit()),
    Provider<MeasurementCubit>(create: (_) => MeasurementCubit()),
    ChangeNotifierProvider<UserProvider>(create: (_) => UserProvider()),
    Provider.value(value: UserContext()),
    Provider.value(value: FirebaseUserContext()),
  ];
}
