import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../feature/main/profile/model/drug_model.dart';
import 'user_state.dart';
import 'package:provider/provider.dart';
import '../user/user_model.dart';

class UserService {
  Future<UserModel> fetchUserInfos({required String uid, required BuildContext context}) async {
    var response = await FirebaseFirestore.instance.collection('Users').doc(uid).get();
    final responseModel = UserModel.fromJson(response.data() ?? {});
    Provider.of<UserProvider>(context, listen: false).setUser(user: responseModel);
    return responseModel;
  }

  Future<void> addUserDrug({required DrugModel drugModel, required BuildContext context}) async {
    try {
      var uid = Provider.of<UserProvider>(context, listen: false).currentUser?.id;
      await FirebaseFirestore.instance.collection('Users').doc(uid).update({
        'usedDrags': FieldValue.arrayUnion([drugModel.toJson()])
      });
    } catch (e) {
      throw UnimplementedError();
    }
  }
}
