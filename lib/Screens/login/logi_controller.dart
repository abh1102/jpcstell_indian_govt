import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/login_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  // Services
  final LoginService _loginService = LoginService();

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Form key
  final formKey = GlobalKey<FormState>();

  // Reactive states
  final isPasswordHidden = true.obs;
  final rememberMe = true.obs;
  final isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;

      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      final response = await _loginService.login(
        email: email,
        password: password,
      );

      if (response.success) {
        Get.snackbar(
          'Success',
          response.message,
          snackPosition: SnackPosition.TOP,
        );

        // Navigate to home page (shell with bottom bar)
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.offAllNamed(AppRoutes.home);
        Get.snackbar(
          'Login Failed',
          response.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on DioException catch (e) {
      String errorMessage = 'Something went wrong. Please try again.';

      if (e.response?.data is Map<String, dynamic>) {
        Get.offAllNamed(AppRoutes.home);
        final data = e.response?.data as Map<String, dynamic>;
        errorMessage = data['message'] as String? ??
            data['detail'] as String? ??
            errorMessage;
      } else if (e.message != null) {
        Get.offAllNamed(AppRoutes.home);
        errorMessage = e.message!;
      }
      Get.offAllNamed(AppRoutes.home);
      Get.snackbar(
        'Login Failed',
        errorMessage,
        snackPosition: SnackPosition.TOP
        ,
      );
    } catch (e) {
      Get.snackbar(
        'Login Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void forgotPassword() {
    Get.toNamed(AppRoutes.forgotPassword);
  }

  void loginWithGoogle() {
    // TODO: Google login
  }

  void loginWithOtp() {
    // TODO: OTP login
  }

  void loginWithEmail() {
    // TODO: Email login
  }

  void register() {
    Get.toNamed(AppRoutes.signup);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();

    super.onClose();
  }
}