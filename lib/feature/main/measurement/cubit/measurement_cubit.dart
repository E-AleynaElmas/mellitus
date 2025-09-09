import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kartal/kartal.dart';
import '../model/measurement_model.dart';
import '../service/measurement_service.dart';
part 'measurement_state.dart';

class MeasurementCubit extends Cubit<MeasurementState> {
  MeasurementCubit() : super(MeasurementInitial());
  final measurementFormKey = GlobalKey<FormState>();

  final TextEditingController measurementValueController = TextEditingController();
  final TextEditingController dateController = TextEditingController(text: DateTime.now().toString().split(' ')[0]);
  final TextEditingController timeController =
      TextEditingController(text: DateTime.now().toString().split(' ')[1].split('.')[0]);
  bool radioValue = true;
  var fetchList7 = <MeasurementModel>[];
  var fetchList14 = <MeasurementModel>[];
  var fetchList30 = <MeasurementModel>[];
  var fetchList90 = <MeasurementModel>[];

  MeasurementService measurementService = MeasurementService();
  void fetchMeasurementData(context) async {
    fetchList7 = await measurementService.receiveMeasurementData(context: context, day: 7);
    fetchList14 = await measurementService.receiveMeasurementData(context: context, day: 14);
    fetchList30 = await measurementService.receiveMeasurementData(context: context, day: 30);
    fetchList90 = await measurementService.receiveMeasurementData(context: context, day: 90);

    emit(MeasurementFetch());
  }

  int calculateMeanValue(List<MeasurementModel> measurementList) {
    if (measurementList.isNotEmpty) {
      var sum = 0;
      for (var i = 0; i < measurementList.length; i++) {
        sum += measurementList[i].measurementValue ?? 0;
      }
      return sum ~/ measurementList.length;
    } else {
      return 0;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData(colorScheme: ColorScheme.light(primary: context.general.colorScheme.onSecondary)),
            child: child ?? const Text(""),
          );
        },
        cancelText: 'İptal Et',
        confirmText: 'Onayla',
        helpText: 'Tarih Seçiniz.',
        initialDatePickerMode: DatePickerMode.day,
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate: DateTime.now());
    if (picked != null) {
      dateController.text = '${picked.year}-${picked.month}-${picked.day}';
      emit(MeasurementDateChanged());
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
        context: context,
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData(colorScheme: ColorScheme.light(primary: context.general.colorScheme.onSecondary)),
            child: child ?? const Text(""),
          );
        },
        initialTime: TimeOfDay.now(),
        helpText: 'Saat Seçiniz.',
        cancelText: 'İptal Et',
        confirmText: 'Onayla');
    if (picked != null) {
      timeController.text = picked.hour.toString() + ' : ' + picked.minute.toString();
      emit(MeasurementTimeChanged());
    }
  }
}
