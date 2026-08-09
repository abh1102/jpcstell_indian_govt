import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Screens/splash/splashBindings/splashBindings.dart';
import 'Screens/splash/splash_screen.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';

class JpcSteelApp extends StatelessWidget {
  const JpcSteelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'JPC Steel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: SplashBinding(),
      getPages: AppPages.pages,
      home: const SplashScreen(),
    );
  }
}
