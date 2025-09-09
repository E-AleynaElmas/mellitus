import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/init/application_initialze.dart';
import 'core/navigation/router.dart';
import 'core/theme/custom_theme.dart';

Future<void> main() async {
  final _applicationInit = ApplicationInitialze();
  await _applicationInit.start();
  runApp(MultiProvider(providers: _applicationInit.productProvider.provider, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   theme: ThemeManager.craeteTheme(),
    //   home: const ChatPageView(),
    // );
    final _appRouter = AppRouter();
    return MaterialApp.router(theme: ThemeManager.craeteTheme(), routerConfig: _appRouter.config());
  }
}
