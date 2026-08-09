import 'package:get/get.dart';

import '../Screens/login/bindings.dart';
import '../Screens/login/logiscreen.dart';
import '../Screens/splash/splashBindings/splashBindings.dart';
import '../Screens/splash/splash_screen.dart';
import 'app_routes.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
  ];
}
