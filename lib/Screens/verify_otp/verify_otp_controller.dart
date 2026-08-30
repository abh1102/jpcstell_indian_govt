import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/otp_service.dart';
import '../../app/storage/otp_storage.dart';
import '../../routes/app_routes.dart';
import '../signup/signup_controller.dart';

class VerifyOtpController extends GetxController {
  final otpController = TextEditingController();
  final signupController = Get.find<SignupController>();

  final formKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final isResending = false.obs;
  final email = ''.obs;

  // ── Resend cooldown ──
  final resendSeconds = 0.obs;
  Timer? _resendTimer;

  final OtpService _otpService = OtpService();

  @override
  void onInit() {
    super.onInit();

    print('========== VERIFY OTP INIT ==========');
    _loadOtpDetails();
    _startResendCooldown();
  }

  Future<void> _loadOtpDetails() async {
    try {
      print('Loading saved email...');

      final savedEmail = await OtpStorage.getEmail();

      print('Saved email: $savedEmail');

      email.value = savedEmail ?? '';

      print('Email observable: ${email.value}');
    } catch (e, stackTrace) {
      print('❌ ERROR LOADING OTP DETAILS');
      print('Error: $e');
      print('StackTrace: $stackTrace');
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

  Future<void> verifyOtp() async {
    print('========== VERIFY OTP CLICKED ==========');

    if (!formKey.currentState!.validate()) {
      print('❌ OTP FORM VALIDATION FAILED');
      return;
    }

    print('✅ OTP FORM VALIDATION PASSED');

    try {
      isLoading.value = true;

      final enteredOtpText = otpController.text.trim();

      print('Entered OTP text: $enteredOtpText');

      final enteredOtp = int.tryParse(enteredOtpText);

      print('Entered OTP integer: $enteredOtp');

      print('Getting saved OTP...');

      final savedOtp = await OtpStorage.getOtp();

      print('Saved OTP: $savedOtp');

      print('Saved email: ${email.value}');

      if (savedOtp == null) {
        print('❌ No OTP found in storage');

        Get.snackbar(
          'OTP Expired',
          'No OTP was found. Please request a new OTP.',
          snackPosition: SnackPosition.TOP,
        );

        return;
      }

      if (enteredOtp == null) {
        print('❌ Entered OTP is not a valid number');
        return;
      }

      print('Comparing OTPs...');
      print('Saved OTP   : $savedOtp');
      print('Entered OTP : $enteredOtp');

      if (savedOtp != enteredOtp) {
        Get.snackbar(
          'Invalid OTP',
          'The OTP you entered is incorrect. Please try again.',
          snackPosition: SnackPosition.TOP,
        );

        return;
      }

      print('✅ OTP MATCHED');

      print('Clearing OTP storage...');

      await OtpStorage.clear();

      print('✅ OTP storage cleared');

      signupController.markOtpVerified();

      Get.snackbar(
        'Success',
        'OTP verified successfully',
        snackPosition: SnackPosition.BOTTOM,
      );

      print('Going back to Signup screen...');

      Get.offNamed(AppRoutes.signup);

      print('========== OTP VERIFICATION COMPLETE ==========');
    } catch (e, stackTrace) {
      print('❌❌ VERIFY OTP ERROR ❌❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('================================');

      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;

      print('Verify loading finished');
    }
  }

  Future<void> resendOtp() async {
    if (!canResend) return;

    print('========== RESEND OTP CLICKED ==========');

    if (email.value.isEmpty) {
      print('❌ Email is empty');

      Get.snackbar(
        'Failed',
        'Email not found. Please go back and try again.',
        snackPosition: SnackPosition.TOP,
      );

      return;
    }

    try {
      isResending.value = true;

      print('Resending OTP to: ${email.value}');

      final response = await _otpService.sendOtp(email.value);

      print('✅ Resend OTP API SUCCESS');
      print('New OTP: ${response.otp}');
      print('Message: ${response.message}');

      await OtpStorage.saveOtp(
        email: email.value,
        otp: response.otp,
      );

      print('✅ New OTP saved');

      Get.snackbar(
        'OTP Sent',
        response.message.isEmpty
            ? 'A new OTP has been sent to your Email'
            : response.message,
        snackPosition: SnackPosition.TOP,
      );

      // Start cooldown after successful resend
      _startResendCooldown();
    } catch (e, stackTrace) {
      print('❌❌ RESEND OTP ERROR ❌❌');
      print('Error: $e');
      print('StackTrace: $stackTrace');
    } finally {
      isResending.value = false;

      print('========== RESEND OTP FINISHED ==========');
    }
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    // Note: Do NOT dispose TextEditingControllers here.
    // Get.offNamed triggers onClose before the widget tree is fully
    // torn down, causing 'TextEditingController used after dispose' errors.
    super.onClose();
  }
}
