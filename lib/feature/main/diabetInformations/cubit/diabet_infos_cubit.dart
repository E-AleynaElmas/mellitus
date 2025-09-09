import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/diabet_infos_model.dart';

part 'diabet_infos_state.dart';

class DiabetInfosCubit extends Cubit<DiabetInfosState> {
  DiabetInfosCubit() : super(DiabetInfosInitial()) {
    fetchDiabetInfos();
  }
  List<DiabetInfosModel> fetchList = [];

  void fetchDiabetInfos() async {
    var data = await diabetInfosRef.orderBy("id").get();
    fetchList = data.docs.map((doc) => doc.data()).toList();
    emit(DiabetInfosFetch());
  }
}
