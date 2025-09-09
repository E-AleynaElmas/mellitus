import 'package:flutter/material.dart';
import 'package:health/health.dart';
import '../model/health_model.dart';
import 'firebase_health_operations.dart';

enum AppState { dataNotFetched, fetchingData, dataReady, noData, authNotGranted }

class HealthService {
  final health = Health();
  List<StepModel> stepDataList = [];
  List<BedTimeModel> timeInBed = [];
  List glucoses = [];
  FirebaseHealthService firebaseHealthService = FirebaseHealthService();
  Future fetchDataAppOpening(BuildContext context) async {
    final types = [HealthDataType.STEPS, HealthDataType.BLOOD_GLUCOSE, HealthDataType.SLEEP_IN_BED];

    final permissions = [HealthDataAccess.READ, HealthDataAccess.READ_WRITE, HealthDataAccess.READ];

    final now = DateTime.now();
    final oneWeekAgo = now.subtract(const Duration(days: 9));
    bool requested = await health.requestAuthorization(types, permissions: permissions);

    if (requested) {
      try {
        stepDataList.clear();
        timeInBed.clear();
        List<HealthDataPoint> healthData =
            await health.getHealthDataFromTypes(types: types, startTime: oneWeekAgo, endTime: now);
        for (var element in healthData) {
          if (element.type == HealthDataType.STEPS) {
            var data = StepModel(element.value as int, element.dateTo);
            stepDataList.add(data);
          }
          if (element.type == HealthDataType.SLEEP_IN_BED) {
            var data = BedTimeModel(element.value as int, element.dateTo);
            timeInBed.add(data);
          }
        }
        // printList();
        firebaseHealthService.updateHealthValues(
            healthModelList: findOnedaytotal(timeInBed), context: context, type: 'sleep');
        firebaseHealthService.updateHealthValues(
            healthModelList: findOnedaytotal(stepDataList), context: context, type: 'step');
      } catch (error) {
        print("Exception in getHealthDataFromTypes: $error");
      }
    } else {
      print("Authorization not granted");
    }
  }

  List<HealthModel> findOnedaytotal(List<HealthModel> list) {
    List<HealthModel> newList = [];
    num totalCount = 0;
    for (var i = 0; i < list.length - 1; i++) {
      if (list.isNotEmpty) {
        if (list[i].date.toString().split(' ')[0] == list[i + 1].date.toString().split(' ')[0]) {
          totalCount += list[i].point!;
        } else {
          totalCount += list[i].point!;
          newList.add(HealthModel(totalCount, list[i].date));
          totalCount = 0;
        }
        if (list[list.length - 1] == list[i + 1]) {
          newList.last.point = list[i + 1].point;
        }
      }
    }
    newList.removeAt(newList.length - 1);
    return newList.reversed.toList();
  }

  printList() {
    findOnedaytotal(timeInBed).forEach((element) {
      print('${element.point}      ${element.date}');
    });
  }
}
