import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../login/widgets/loginFields.dart';
import 'forgot_password_controller.dart';

class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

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

          child: Obx(() {
            switch (controller.currentStep.value) {
              case 2:
                return _buildOtpStep();
              case 3:
                return _buildNewPasswordStep();
              default:
                return _buildEmailStep();
            }
          }),
        ),
      ),
    );
  }

  // =========================
  // STEP 1: Enter Email
  // =========================

  Widget _buildEmailStep() {
    return Form(
      key: controller.emailFormKey,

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
            'Forgot Password?',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Enter your email to receive an OTP',
            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 18,
              color: AppColors.textBodyAlt,
            ),
          ),

          const SizedBox(height: 30),

          // =========================
          // EMAIL
          // =========================

          AppTextField(
            controller: controller.emailController,
            hintText: 'Email Address',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => controller.sendOtp(),

            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email address';
              }

              final emailPattern = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

              if (!emailPattern.hasMatch(value.trim())) {
                return 'Please enter a valid email address';
              }

              return null;
            },
          ),

          const SizedBox(height: 28),

          // =========================
          // SEND OTP BUTTON
          // =========================

          Obx(
            () => SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.sendOtp,

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,

                  disabledBackgroundColor: AppColors.primaryDisabled,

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
                        'Send OTP',

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // =========================
          // BACK TO LOGIN
          // =========================

          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const Text(
                'Remember your password? ',

                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textBody,
                ),
              ),

              GestureDetector(
                onTap: () => Get.back(),

                child: const Text(
                  'Login',

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // =========================
  // STEP 2: Verify OTP
  // =========================

  Widget _buildOtpStep() {
    return Form(
      key: controller.otpFormKey,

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

                  disabledBackgroundColor: AppColors.primaryDisabled,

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
          // RESEND OTP WITH COUNTDOWN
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

          // =========================
          // BACK BUTTON
          // =========================

          GestureDetector(
            onTap: controller.goBack,

            child: const Text(
              '← Back',

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // =========================
  // STEP 3: Set New Password
  // =========================

  Widget _buildNewPasswordStep() {
    return Form(
      key: controller.passwordFormKey,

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
            'Set New Password',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Create a new password for your account',
            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 18,
              color: AppColors.textBodyAlt,
            ),
          ),

          const SizedBox(height: 30),

          // =========================
          // NEW PASSWORD
          // =========================

          Obx(
            () => AppTextField(
              controller: controller.newPasswordController,
              hintText: 'New Password',
              prefixIcon: Icons.lock_outline,
              obscureText: controller.isPasswordHidden.value,

              textInputAction: TextInputAction.next,

              suffixIcon: IconButton(
                onPressed: controller.togglePasswordVisibility,

                icon: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,

                  color: AppColors.iconMedium,
                ),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter new password';
                }

                if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                }

                return null;
              },
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // CONFIRM PASSWORD
          // =========================

          Obx(
            () => AppTextField(
              controller: controller.confirmPasswordController,
              hintText: 'Confirm Password',
              prefixIcon: Icons.lock_outline,
              obscureText: controller.isConfirmPasswordHidden.value,

              textInputAction: TextInputAction.done,
              onSubmitted: (_) => controller.resetPassword(),

              suffixIcon: IconButton(
                onPressed: controller.toggleConfirmPasswordVisibility,

                icon: Icon(
                  controller.isConfirmPasswordHidden.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,

                  color: AppColors.iconMedium,
                ),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please confirm your password';
                }

                if (value != controller.newPasswordController.text) {
                  return 'Passwords do not match';
                }

                return null;
              },
            ),
          ),

          const SizedBox(height: 28),

          // =========================
          // RESET PASSWORD BUTTON
          // =========================

          Obx(
            () => SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.resetPassword,

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,

                  disabledBackgroundColor: AppColors.primaryDisabled,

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
                        'Reset Password',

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
          // BACK BUTTON
          // =========================

          GestureDetector(
            onTap: controller.goBack,

            child: const Text(
              '← Back',

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
