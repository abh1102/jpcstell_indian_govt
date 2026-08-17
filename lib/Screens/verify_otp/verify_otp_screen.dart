import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'verify_otp_controller.dart';
import '../login/widgets/loginFields.dart';

class VerifyOtpScreen extends GetView<VerifyOtpController> {
  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),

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
                    color: Color(0xFF071A41),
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
                      color: Color(0xFF17233D),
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
                        backgroundColor: const Color(0xFF0645C2),

                        disabledBackgroundColor:
                            const Color(0xFF6D91D8),

                        foregroundColor: Colors.white,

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
                                color: Colors.white,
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
                // RESEND
                // =========================

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      'Didn\'t receive? ',

                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF17233C),
                      ),
                    ),

                    Obx(
                      () => GestureDetector(
                        onTap: controller.isResending.value
                            ? null
                            : controller.resendOtp,

                        child: Text(
                          controller.isResending.value
                              ? 'Sending...'
                              : 'Resend OTP',

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF0645C2),
                          ),
                        ),
                      ),
                    ),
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
