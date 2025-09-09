import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:health/health.dart';
import '../model/measurement_model.dart';
import '../../../../product/service/user_state.dart';
import 'package:provider/provider.dart';

abstract class IMeasurementService {
  Future<void> setManualMeasurementValue({required MeasurementModel measurementModel, required BuildContext context});

  Future<List> receiveMeasurementData({required BuildContext context, required int day});
}

class MeasurementService extends IMeasurementService {
  @override
  Future setManualMeasurementValue({required MeasurementModel measurementModel, required BuildContext context}) async {
    try {
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
          .collection('Measurements')
          .doc(measurementModel.dateTime.toString())
          .set(measurementModel.toJson());
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Future<List<MeasurementModel>> receiveMeasurementData({required BuildContext context, required int day}) async {
    try {
      var data = await FirebaseFirestore.instance
          .collection('Users')
          .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
          .collection('Measurements')
          .where('dateTime',
              isLessThanOrEqualTo: DateTime.now.toString(),
              isGreaterThan: DateTime.now().subtract(Duration(days: day)).toString())
          .get();

      final items = data.docs.map((e) {
        final item = MeasurementModel.fromJson(e.data());
        return item;
      }).toList();
      print(items.length);
      return items;
    } catch (e) {
      throw UnimplementedError();
    }
  }

  Future fetchBluetoothValues(context) async {
final health = Health();
    List<MeasurementModel> glucoses = [];

    final now = DateTime.now();
    final oneWeekAgo = now.subtract(const Duration(days: 90));
    bool requested =
        await health.requestAuthorization([HealthDataType.BLOOD_GLUCOSE], permissions: [HealthDataAccess.READ_WRITE]);

    if (requested) {
      try {
        var glucosesList = await health.getHealthDataFromTypes(types: [HealthDataType.BLOOD_GLUCOSE], startTime: oneWeekAgo, endTime: now);

        for (var element in glucosesList) {
          var data = MeasurementModel(element.value as int, element.dateTo);
          glucoses.add(data);
          await FirebaseFirestore.instance
              .collection('Users')
              .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
              .collection('Measurements')
              .doc(element.dateTo.toString())
              .set({'measurementValue': element.value as int, 'dateTime': element.dateTo.toString()});
        }

        log(glucoses.toString());
      } catch (error) {
        print("Exception in getHealthDataFromTypes: $error");
      }
    } else {
      print("Authorization not granted");
    }
  }
}
