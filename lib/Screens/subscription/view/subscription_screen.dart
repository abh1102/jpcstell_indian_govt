import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/subscription_controller.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  /// Whether this tab is the currently visible one. The loading indicator is
  /// only animated while visible to avoid running hidden animations.
  final bool isActive;

  const SubscriptionScreen({
    super.key,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Subscription',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: Stack(
          children: [
            // ======================================================
            // WEBVIEW
            // ======================================================
            InAppWebView(
              initialUrlRequest: URLRequest(
                url: WebUri(controller.url),
              ),
              onLoadStart: (webController, url) =>
                  controller.onLoadStart(),
              onLoadStop: (webController, url) =>
                  controller.onLoadStop(),
              onReceivedError: (webController, request, error) =>
                  controller.onLoadError(),
            ),

            // ======================================================
            // LOADING OVERLAY (only while this tab is visible)
            // ======================================================
            Obx(
              () => controller.isLoading.value && isActive
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryDark,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
