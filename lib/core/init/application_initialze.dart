import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:kartal/kartal.dart';

import '../../firebase_options.dart';
import '../../product/state/product_providers.dart';
import 'package:timeago/timeago.dart' as timeago;

class ApplicationInitialze {
  late final ProductProvider productProvider;
  ApplicationInitialze() {
    WidgetsFlutterBinding.ensureInitialized();
    productProvider = ProductProvider();
  }
  Future<void> start() async {
    timeago.setLocaleMessages('tr', timeago.TrMessages());

    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await DeviceUtility.instance.initPackageInfo();
  }
}
