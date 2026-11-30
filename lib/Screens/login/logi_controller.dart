import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/login_service.dart';
import '../../app/services/storage_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  // Services
  final LoginService _loginService = LoginService();
  final StorageService _storageService = StorageService();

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
  final RxBool isPolicyAccepted = false.obs;

  void togglePolicyAcceptance(bool value) {
    isPolicyAccepted.value = value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  Future<void> login() async {
    if (!isPolicyAccepted.value) {
      Get.snackbar(
        'Required',
        'Please agree to the Privacy Policy and Terms & Conditions.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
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

      print('========== LOGIN RESPONSE ==========');
      print('Success: ${response.success}');
      print('Message: ${response.message}');
      print('Token: ${response.token}');
      print('UserId: ${response.userId}');
      print('User: ${response.user}');
      print('====================================');

      if (response.success) {
        // Save user details to SharedPreferences
        if (response.user != null) {
          await _storageService.saveUserDetails(response.user!);
          print('✅ User details saved: ${response.user}');
        } else {
          // Fallback: save at minimum the email the user typed
          await _storageService.saveFromRegister(
            fullName: '',
            email: email,
            contactNo: '',
          );
        }
        // Save user_id if returned at top level (outside user object)
        if (response.userId != null) {
          await _storageService.setUserId(response.userId!);
          print('✅ User ID saved: ${response.userId}');
        }
        print('✅ Stored userId: ${StorageService().userId}');
        if (response.token != null) {
          await _storageService.saveToken(response.token!);
        }

        Get.snackbar(
          'Success',
          response.message,
          snackPosition: SnackPosition.TOP,
        );

        // Navigate to home page (shell with bottom bar)
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar(
          'Login Failed',
          response.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on DioException catch (e) {
      String errorMessage = 'Something went wrong. Please try again.';

      if (e.response?.data is Map<String, dynamic>) {
        final data = e.response?.data as Map<String, dynamic>;
        errorMessage = data['message'] as String? ??
            data['detail'] as String? ??
            errorMessage;
      } else if (e.message != null) {
        errorMessage = e.message!;
      }

      Get.snackbar(
        'Login Failed',
        errorMessage,
        snackPosition: SnackPosition.TOP,
      );
    } catch (e, stackTrace) {
      print('Login error: $e');
      print('Login stackTrace: $stackTrace');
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
    // Note: Do NOT dispose TextEditingControllers here.
    // Get.offAllNamed triggers onClose before the widget tree is fully
    // torn down, causing 'TextEditingController used after dispose' errors.
    super.onClose();
  }
}