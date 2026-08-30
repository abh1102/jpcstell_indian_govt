import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import 'verify_otp_controller.dart';
import '../login/widgets/loginFields.dart';

class VerifyOtpScreen extends GetView<VerifyOtpController> {
  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 36,
            vertical: 20,
          ),

          child: Form(
            key: controller.formKey,

            child: Column(
              children: [

                const SizedBox(height: 15),

                // =========================
                // JPC LOGO
                // =========================

                Image.asset(
                  'assets/images/jpc.png',
                  width: 145,
                  height: 120,

                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 10),

                const Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 6),

                Obx(
                  () => Text(
                    controller.email.value.isEmpty
                        ? 'Enter the OTP sent to your email'
                        : 'Enter the OTP sent to ${controller.email.value}',
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 18,
                      color: AppColors.textBodyAlt,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // =========================
                // OTP
                // =========================

                AppTextField(
                  controller: controller.otpController,
                  hintText: 'Enter OTP',
                  prefixIcon: Icons.pin_outlined,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  maxLength: 6,
                  onSubmitted: (_) => controller.verifyOtp(),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter OTP';
                    }

                    if (value.trim().length != 6) {
                      return 'OTP must be 6 digits';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // =========================
                // VERIFY BUTTON
                // =========================

                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.verifyOtp,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,

                        disabledBackgroundColor:
                            AppColors.primaryDisabled,

                        foregroundColor: AppColors.white,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: controller.isLoading.value
                          ? const SizedBox(
                              width: 22,
                              height: 22,

                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.white,
                              ),
                            )
                          : const Text(
                              'Verify',

                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // RESEND WITH COUNTDOWN
                // =========================

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      "Didn't receive? ",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textBody,
                      ),
                    ),

                    Obx(() {
                      if (controller.isResending.value) {
                        return const Text(
                          'Sending...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDisabled,
                          ),
                        );
                      }

                      if (!controller.canResend) {
                        return Text(
                          'Resend OTP (${controller.resendSeconds.value}s)',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDisabled,
                          ),
                        );
                      }

                      return GestureDetector(
                        onTap: controller.resendOtp,
                        child: const Text(
                          'Resend OTP',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    }),
                  ],
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
