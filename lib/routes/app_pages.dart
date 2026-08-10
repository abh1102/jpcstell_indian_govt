import 'package:get/get.dart';

import '../Screens/home/view/key_indicators_all_screen.dart';
import '../Screens/home/view/latest_news_all_screen.dart';
import '../Screens/login/bindings.dart';
import '../Screens/login/logiscreen.dart';
import '../Screens/main/bindings.dart';
import '../Screens/main/main_screen.dart';
import '../Screens/signup/bindings.dart';
import '../Screens/signup/signup_screen.dart';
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

    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupScreen(),
      binding: SignupBinding(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => const MainScreen(),
      binding: MainBinding(),
    ),

    GetPage(
      name: AppRoutes.keyIndicatorsAll,
      page: () => const KeyIndicatorsAllScreen(),
    ),

    GetPage(
      name: AppRoutes.latestNewsAll,
      page: () => const LatestNewsAllScreen(),
    ),
  ];
}
