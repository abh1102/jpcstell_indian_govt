import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  // Controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final contactController = TextEditingController();
  final purposeController = TextEditingController();
  final passwordController = TextEditingController();

  // Form key
  final formKey = GlobalKey<FormState>();

  // Reactive states
  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  // Tracks whether the user has attempted to submit the form
  bool _submittedOnce = false;

  // Selected purpose (used by the purpose picker & future API)
  String? get selectedPurpose =>
      purposeController.text.trim().isEmpty
          ? null
          : purposeController.text.trim();

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void selectPurpose(String purpose) {
    purposeController.text = purpose;

    // Revalidate so the purpose error clears immediately after selection
    if (_submittedOnce) {
      formKey.currentState?.validate();
    }
  }

  Future<void> sendOtp() async {
    _submittedOnce = true;

    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;

      // TODO:
      // Call send OTP API here

      await Future.delayed(
        const Duration(seconds: 2),
      );

      Get.snackbar(
        'OTP Sent',
        'OTP has been sent to your Email',
        snackPosition: SnackPosition.TOP,
      );

      // TODO:
      // Navigate to OTP verification screen

    } catch (e) {
      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    contactController.dispose();
    purposeController.dispose();
    passwordController.dispose();

    super.onClose();
  }
}
