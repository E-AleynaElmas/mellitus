import 'dart:collection';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../diabetInformations/model/diabet_infos_model.dart';
import '../service/health_service.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  HealthService healthService = HealthService();
  double water = 0;
  // ignore: prefer_typing_uninitialized_variables
  var info;
  Map<String, dynamic> stepData = {};
  Map<String, dynamic> sleepData = {};
  DashboardCubit() : super(DashboardInitial()) {
    fetchInfosCard();
  }

  Future<void> fetchInfosCard() async {
    var data = await diabetInfosRef.get();
    info = data.docs.elementAt(Random().nextInt(data.docs.length));
  }

  Future<void> fetchHealthDatas(BuildContext context) async {
    await healthService.fetchDataAppOpening(context);
    var healthData = await healthService.firebaseHealthService.fetchLastData(context: context);
    if (healthData != null) {
      var sleep = await healthData.first.data();
      var step = await healthData.last.data();
      sleepData = SplayTreeMap<String, dynamic>.from(sleep, (a, b) => a.compareTo(b));
      stepData = SplayTreeMap<String, dynamic>.from(step, (a, b) => a.compareTo(b));
    }

    emit(DashboardFetch());
  }


  void addDailyWaterAmount(double amount) {
    var amountL = amount / 1000;
    water = water + amountL;
    emit(DashboardWaterAdeed());
  }
}
