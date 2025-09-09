import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../model/health_model.dart';
import 'package:provider/provider.dart';

import '../../../../product/service/user_state.dart';

abstract class IFirebaseHealthService {
  Future<void> updateHealthValues(
      {required List<HealthModel> healthModelList, required BuildContext context, required String type});
  Future<void> setHealthValues(
      {required List<HealthModel> healthModelList, required BuildContext context, required String type});
  Future fetchLastData({required BuildContext context});
}

class FirebaseHealthService extends IFirebaseHealthService {
  @override
  Future<dynamic> fetchLastData({required BuildContext context}) async {
    try {
      var data = await FirebaseFirestore.instance
          .collection('Users')
          .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
          .collection('HealthValues')
          .limit(7)
          .get();

      return data.docs;
    } catch (e) {
      throw UnimplementedError();
    }
  }

  @override
  Future<void> updateHealthValues(
      {required List<HealthModel> healthModelList, required BuildContext context, required String type}) async {
    try {
      if (healthModelList.isNotEmpty) {
        for (var i = 0; i < healthModelList.length; i++) {
          await FirebaseFirestore.instance
              .collection('Users')
              .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
              .collection('HealthValues')
              .doc(type)
              .update({healthModelList[i].date.toString().split(' ')[0]: healthModelList[i].point});
        }
      } else {
        return;
      }
    } catch (e) {
      print(e.toString());
      throw UnimplementedError();
    }
  }

  @override
  Future<void> setHealthValues(
      {required List<HealthModel> healthModelList, required BuildContext context, required String type}) async {
    try {
      for (var i = 0; i < healthModelList.length; i++) {
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(Provider.of<UserProvider>(context, listen: false).currentUser?.id ?? '')
            .collection('HealthValues')
            .doc(type)
            .set({});
      }
    } catch (e) {
      throw UnimplementedError();
    }
  }
}
