import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/forgot_password_service.dart';
import '../../app/services/otp_service.dart';
import '../../app/storage/otp_storage.dart';
import '../../core/constants/app_colors.dart';
import '../../routes/app_routes.dart';

class ForgotPasswordController extends GetxController {
  // Step management: 1 = enter email, 2 = verify OTP, 3 = set new password
  final currentStep = 1.obs;

  // Text controllers
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Form keys for each step
  final emailFormKey = GlobalKey<FormState>();
  final otpFormKey = GlobalKey<FormState>();
  final passwordFormKey = GlobalKey<FormState>();

  // Reactive states
  final isLoading = false.obs;
  final isResending = false.obs;
  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;
  final email = ''.obs;
  final userId = 0.obs;

  // ── Resend cooldown ──
  final resendSeconds = 0.obs;
  Timer? _resendTimer;

  // Services
  final OtpService _otpService = OtpService();
  final ForgotPasswordService _forgotPasswordService = ForgotPasswordService();

  // =========================
  // STEP 1: Send OTP to email
  // =========================

  Future<void> sendOtp() async {
    if (!emailFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final enteredEmail = emailController.text.trim();

      print('========== FORGOT PASSWORD: SEND OTP ==========');
      print('Email: $enteredEmail');

      final response = await _otpService.sendOtp(enteredEmail);

      print('✅ OTP sent successfully');
      print('OTP: ${response.otp}');
      print('Message: ${response.message}');
      print('User ID: ${response.userId}');

      await OtpStorage.saveOtp(
        email: enteredEmail,
        otp: response.otp,
        userId: response.userId,
      );

      email.value = enteredEmail;
      if (response.userId != null) {
        userId.value = response.userId!;
      }

      Get.snackbar(
        'OTP Sent',
        response.message.isEmpty
            ? 'An OTP has been sent to your email'
            : response.message,
        snackPosition: SnackPosition.TOP,
      );

      currentStep.value = 2;
      _startResendCooldown();

      print('========== STEP 2: VERIFY OTP ==========');
    } catch (e, stackTrace) {
      print('❌❌ SEND OTP ERROR ❌❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      String errorMessage = 'Something went wrong. Please try again.';

      if (e is DioException && e.response?.data is Map<String, dynamic>) {
        final data = e.response?.data as Map<String, dynamic>;
        errorMessage = data['message'] as String? ??
            data['detail'] as String? ??
            errorMessage;
      }

      Get.snackbar(
        'Failed',
        errorMessage,
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // STEP 2: Verify OTP
  // =========================

  Future<void> verifyOtp() async {
    if (!otpFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final enteredOtpText = otpController.text.trim();
      final enteredOtp = int.tryParse(enteredOtpText);

      print('========== FORGOT PASSWORD: VERIFY OTP ==========');
      print('Entered OTP: $enteredOtp');

      final savedOtp = await OtpStorage.getOtp();
      final savedEmail = await OtpStorage.getEmail();

      print('Saved OTP: $savedOtp');
      print('Saved Email: $savedEmail');

      if (savedOtp == null) {
        Get.snackbar(
          'OTP Expired',
          'No OTP was found. Please request a new OTP.',
          snackPosition: SnackPosition.TOP,
        );
        return;
      }

      if (enteredOtp == null) {
        Get.snackbar(
          'Invalid OTP',
          'Please enter a valid 6-digit OTP.',
          snackPosition: SnackPosition.TOP,
        );
        return;
      }

      if (savedOtp != enteredOtp) {
        Get.snackbar(
          'Invalid OTP',
          'The OTP you entered is incorrect. Please try again.',
          snackPosition: SnackPosition.TOP,
        );
        return;
      }

      print('✅ OTP VERIFIED');

      await OtpStorage.clear();

      currentStep.value = 3;

      print('========== STEP 3: SET NEW PASSWORD ==========');
    } catch (e, stackTrace) {
      print('❌❌ VERIFY OTP ERROR ❌❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // STEP 3: Reset Password
  // =========================

  Future<void> resetPassword() async {
    if (!passwordFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final newPassword = newPasswordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      print('========== FORGOT PASSWORD: RESET PASSWORD ==========');
      print('User ID: ${userId.value}');
      print('Email: ${email.value}');
      print('New Password: $newPassword');
      print('Confirm Password: $confirmPassword');

      if (newPassword != confirmPassword) {
        Get.snackbar(
          'Password Mismatch',
          'Passwords do not match. Please try again.',
          snackPosition: SnackPosition.TOP,
        );
        return;
      }

      // Try to get user_id from reactive state, or fallback to OtpStorage
      int currentUserId = userId.value;
      if (currentUserId == 0) {
        final storedUserId = await OtpStorage.getUserId();
        if (storedUserId != null) {
          currentUserId = storedUserId;
        }
      }

      print('Final User ID for reset: $currentUserId');

      final response = await _forgotPasswordService.sendResetRequest(
        userId: currentUserId,
        email: email.value,
        password: newPassword,
      );

      print('API Response: $response');

      print('✅ PASSWORD RESET SUCCESSFUL: $response');

      // Show success dialog
      Get.dialog(
        Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceSuccess,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 32,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Success',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Your password has been reset successfully.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back(); // close dialog
                      Get.offAllNamed(AppRoutes.login); // navigate to login
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        barrierDismissible: false,
      );

      print('========== PASSWORD RESET COMPLETE ==========');
    } catch (e, stackTrace) {
      print('❌❌ RESET PASSWORD ERROR ❌❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      String errorMessage = 'Something went wrong. Please try again.';

      if (e is DioException && e.response?.data is Map<String, dynamic>) {
        final data = e.response?.data as Map<String, dynamic>;
        errorMessage = data['message'] as String? ??
            data['detail'] as String? ??
            errorMessage;
      }

      Get.snackbar(
        'Failed',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── RESEND COOLDOWN ──

  bool get canResend => resendSeconds.value == 0;

  void _startResendCooldown() {
    resendSeconds.value = 10;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value > 0) {
        resendSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  // =========================
  // Resend OTP
  // =========================

  Future<void> resendOtp() async {
    if (!canResend) return;

    if (email.value.isEmpty) {
      Get.snackbar(
        'Failed',
        'Email not found. Please go back and try again.',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    try {
      isResending.value = true;

      print('========== RESEND OTP ==========');
      print('Resending OTP to: ${email.value}');

      final response = await _otpService.sendOtp(email.value);

      print('✅ Resend OTP API SUCCESS');
      print('New OTP: ${response.otp}');

      await OtpStorage.saveOtp(
        email: email.value,
        otp: response.otp,
      );

      Get.snackbar(
        'OTP Sent',
        response.message.isEmpty
            ? 'A new OTP has been sent to your email'
            : response.message,
        snackPosition: SnackPosition.TOP,
      );

      // Start cooldown after successful resend
      _startResendCooldown();
    } catch (e, stackTrace) {
      print('❌ RESEND OTP ERROR ❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');
    } finally {
      isResending.value = false;
    }
  }

  // =========================
  // Back navigation
  // =========================

  void goBack() {
    if (currentStep.value > 1) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  // =========================
  // Toggle visibility
  // =========================

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    // Note: Do NOT dispose TextEditingControllers here.
    // Get.offAllNamed triggers onClose before the widget tree is fully
    // torn down, causing 'TextEditingController used after dispose' errors.
    super.onClose();
  }
}
