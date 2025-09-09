import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kartal/kartal.dart';
import '../../../../product/service/user_state.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());
  final drugFormKey = GlobalKey<FormState>();

  final TextEditingController drugNameController = TextEditingController();
  final TextEditingController drugMgController = TextEditingController();
  final TextEditingController timesController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  Future<void> selectTime(BuildContext context, timeController) async {
    final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData(colorScheme: ColorScheme.light(primary: context.general.colorScheme.onSecondary)),
            child: child ?? const Text(""),
          );
        },
        helpText: 'Saat Seçiniz.',
        cancelText: 'İptal Et',
        confirmText: 'Onayla');
    if (picked != null) {
      timeController.text = '${picked.hour} : ${picked.minute}';
      emit(DrugTimeChanged());
    }
  }

  void addedDailyAmountDrug() {
    emit(DrugDailyAmountAdded());
  }

  Future<void> share(context) async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    var phonenumber = Provider.of<UserProvider>(context, listen: false).currentUser?.relativePhoneNumber;
    // https://www.google.com/maps/@42.585444,13.007813,6z
    final maps = 'https://www.google.com/maps/search/${position.latitude},${position.longitude}';

    final link = WhatsAppUnilink(
      phoneNumber: phonenumber,
      text:
          ("Merhaba, öncelikle lütfen endişelenme. Şu an bu konumdayım. Ve yardımına ihtiyacım var. Lütfen yanıma gel ve bana destek ol. \n\nBu mesaj ${Provider.of<UserProvider>(context, listen: false).currentUser?.name} tarafından Mellitus uygulaması aracılığıyla tarafınıza iletilmiştir.\n\n$maps"),
    );
    // ignore: deprecated_member_use
    await launch('$link');
  }
}
