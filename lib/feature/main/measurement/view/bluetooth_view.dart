import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart'; // <- DEĞİŞTİ
import 'package:kartal/kartal.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/constants/image_constants.dart';
import '../../../../product/utils/padding/page_padding.dart';
import '../../../../product/utils/radius/general_radius.dart';
import '../../../../product/utils/size/widget_size.dart';
import '../../measurement/service/measurement_service.dart';

@RoutePage()
class BluetoothView extends StatefulWidget {
  const BluetoothView({super.key});

  @override
  State<BluetoothView> createState() => _BluetoothViewState();
}

class _BluetoothViewState extends State<BluetoothView> {
  bool animation = true;
  BluetoothDevice? device;
  StreamSubscription<List<ScanResult>>? _scanSub;

  @override
  void initState() {
    super.initState();
    _startScanAndConnect();
  }

  Future<void> _startScanAndConnect() async {
    await FlutterBluePlus.stopScan();
    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 20));

    _scanSub = FlutterBluePlus.scanResults.listen((results) async {
      for (final r in results) {
        final name = r.device.platformName;
        if (name.startsWith('Contour')) {
          await FlutterBluePlus.stopScan();
          _scanSub?.cancel();
          _scanSub = null;

          try {
            await r.device.connect(timeout: const Duration(seconds: 10));
            if (!mounted) return;
            setState(() {
              animation = false;
              device = r.device;
            });
            await MeasurementService().fetchBluetoothValues(context);
          } catch (e) {
            if (!mounted) return;
          }
          break;
        }
      }
    }, onError: (e) {
      if (!mounted) return;
    });
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    _scanSub = null;
    // Cihaz bağlıysa güvenli kapat
    final d = device;
    if (d != null) {
      d.disconnect();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSearching = animation;
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: context.sized.height * (isSearching ? .05 : .25),
                ),
                child: Lottie.asset(
                  isSearching ? ImageConstants.instance.bluetoothLottie : ImageConstants.instance.checkedLottie,
                ),
              ),
              Positioned(
                top: 100,
                child: Padding(
                  padding: const PagePadding.all(),
                  child: SizedBox(
                    width: context.sized.width * 0.9,
                    child: Column(
                      children: [
                        Text(
                          isSearching
                              ? 'Contour Plus One cihazını bulmaya çalışıyoruz.'
                              : 'Contour Plus One cihazını bulduk.',
                          style: context.general.textTheme.headlineLarge,
                          textAlign: TextAlign.center,
                        ),
                        context.sized.emptySizedHeightBoxLow,
                        Text(
                          isSearching
                              ? 'Cihazınızın açık olduğundan emin olun ve telefonunuza yaklaştırın.'
                              : 'Şimdi "Devam" butonuna basarak cihazından verileri almamıza izin verebilirsin.',
                          style: context.general.textTheme.titleSmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            width: context.sized.width * 0.8,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xff292f3b),
                alignment: Alignment.centerLeft,
                shape: RoundedRectangleBorder(
                  borderRadius: const GeneralRadius.allNormal(),
                  side: BorderSide(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ),
              onPressed: () async {
                if (isSearching) {
                  await FlutterBluePlus.stopScan();
                  _scanSub?.cancel();
                  _scanSub = null;
                } else {
                  await device?.disconnect();
                  if (mounted) {
                    setState(() {
                      animation = true;
                      device = null;
                    });
                  }
                }
                context.route.navigation.pop();
              },
              icon: Icon(
                isSearching ? Icons.cancel : Icons.check_circle,
                size: WidgetSizes.spacingML,
                color: context.general.colorScheme.onSecondary,
              ),
              label: Center(
                child: Text(
                  isSearching ? 'İptal Et' : 'Devam Et',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
