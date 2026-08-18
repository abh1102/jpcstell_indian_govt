import 'package:get/get.dart';

import '../../../app/config/api_config.dart';

class SubscriptionController extends GetxController {
  // ----------------------------------------------------------
  // URL
  // ----------------------------------------------------------

  // final String url = ApiConfig.subscriptionUrl;
final String url="https://www.chatgpt.com";
  // ----------------------------------------------------------
  // LOADING STATE
  // ----------------------------------------------------------

  final isLoading = true.obs;

  void onLoadStart() {
    isLoading.value = true;
  }

  void onLoadStop() {
    isLoading.value = false;
  }

  void onLoadError() {
    isLoading.value = false;
  }
}
