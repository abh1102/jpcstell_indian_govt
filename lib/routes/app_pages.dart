import 'package:get/get.dart';

import '../Screens/ai_assistant/bindings/ai_assistant_binding.dart';
import '../Screens/ai_assistant/view/ai_assistant_screen.dart';
import '../Screens/home/view/key_indicators_all_screen.dart';
import '../Screens/home/view/latest_news_all_screen.dart';
import '../Screens/login/bindings.dart';
import '../Screens/login/logiscreen.dart';
import '../Screens/forgot_password/bindings.dart';
import '../Screens/forgot_password/forgot_password_screen.dart';
import '../Screens/change_password/bindings/change_password_binding.dart';
import '../Screens/change_password/view/change_password_screen.dart';
import '../Screens/main/bindings.dart';
import '../Screens/main/main_screen.dart';
import '../Screens/notification/bindings/notification_binding.dart';
import '../Screens/notification/view/notification_screen.dart';
import '../Screens/price/bindings/price_binding.dart';
import '../Screens/price/view/price_screen.dart';
import '../Screens/profile/bindings/profile_menu_binding.dart';
import '../Screens/profile/view/profile_menu_screen.dart';
import '../Screens/personal_info/bindings/personal_info_binding.dart';
import '../Screens/personal_info/view/personal_info_screen.dart';
import '../Screens/saved_reports/bindings/saved_reports_binding.dart';
import '../Screens/saved_reports/view/saved_reports_screen.dart';
import '../Screens/signup/bindings.dart';
import '../Screens/signup/signup_screen.dart';
import '../Screens/splash/splashBindings/splashBindings.dart';
import '../Screens/tickets/bindings/new_ticket_binding.dart';
import '../Screens/tickets/view/new_ticket_screen.dart';
import '../Screens/splash/splash_screen.dart';
import '../Screens/verify_otp/bindings.dart';
import '../Screens/verify_otp/verify_otp_screen.dart';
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
      name: AppRoutes.verifyOtp,
      page: () => const VerifyOtpScreen(),
      binding: VerifyOtpBinding(),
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

    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileMenuScreen(),
      binding: ProfileMenuBinding(),
    ),

    GetPage(
      name: AppRoutes.notification,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),

    GetPage(
      name: AppRoutes.price,
      page: () => const PriceScreen(),
      binding: PriceBinding(),
    ),

    GetPage(
      name: AppRoutes.newTicket,
      page: () => const NewTicketScreen(),
      binding: NewTicketBinding(),
    ),

    GetPage(
      name: AppRoutes.aiAssistant,
      page: () => const JpcAiAssistantScreen(),
      binding: AiAssistantBinding(),
      transition: Transition.rightToLeft,
    ),

    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordScreen(),
      binding: ForgotPasswordBinding(),
    ),

    GetPage(
      name: AppRoutes.personalInfo,
      page: () => const PersonalInfoScreen(),
      binding: PersonalInfoBinding(),
    ),

    GetPage(
      name: AppRoutes.savedReports,
      page: () => const SavedReportsScreen(),
      binding: SavedReportsBinding(),
    ),

    GetPage(
      name: AppRoutes.changePassword,
      page: () => const ChangePasswordScreen(),
      binding: ChangePasswordBinding(),
    ),
  ];
}
