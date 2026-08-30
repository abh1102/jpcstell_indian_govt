import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/change_password_service.dart';
import '../../../app/services/storage_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class ChangePasswordController extends GetxController {
  // Text controllers
  final emailController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Form key
  final formKey = GlobalKey<FormState>();

  // Reactive states
  final isLoading = false.obs;
  final isCurrentPasswordHidden = true.obs;
  final isNewPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;

  // Services
  final ChangePasswordService _changePasswordService = ChangePasswordService();
  final StorageService _storageService = StorageService();

  @override
  void onInit() {
    super.onInit();
    // Pre-fill email from stored user data
    emailController.text = _storageService.email;
  }

  // =========================
  // CHANGE PASSWORD
  // =========================

  Future<void> changePassword() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final email = emailController.text.trim();
      final currentPassword = currentPasswordController.text.trim();
      final newPassword = newPasswordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      print('========== CHANGE PASSWORD ==========');
      print('Email: $email');
      print('User ID: ${_storageService.userId}');
      print('Current Password: $currentPassword');
      print('New Password: $newPassword');
      print('Confirm Password: $confirmPassword');

      if (newPassword != confirmPassword) {
        Get.snackbar(
          'Password Mismatch',
          'New password and confirm password do not match.',
          snackPosition: SnackPosition.TOP,
        );
        return;
      }

      final response = await _changePasswordService.changePassword(
        userId: _storageService.userId,
        email: email,
        password: newPassword,
      );

      print('✅ CHANGE PASSWORD SUCCESS');
      print('Response: $response');

      final message = response['message'] as String? ?? 'Password updated successfully';

      // Clear the fields
      emailController.clear();
      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();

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
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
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
                      Get.offAllNamed(AppRoutes.home); // navigate to home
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
    } on DioException catch (e) {
      print('❌ CHANGE PASSWORD DIO ERROR');
      print('Error: ${e.message}');
      print('Status: ${e.response?.statusCode}');
      print('Data: ${e.response?.data}');

      String errorMessage = 'Something went wrong. Please try again.';

      if (e.response?.data is Map<String, dynamic>) {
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
    } catch (e, stackTrace) {
      print('❌ CHANGE PASSWORD UNKNOWN ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // TOGGLE VISIBILITY
  // =========================

  void toggleCurrentPasswordVisibility() {
    isCurrentPasswordHidden.value = !isCurrentPasswordHidden.value;
  }

  void toggleNewPasswordVisibility() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  @override
  void onClose() {
    // Note: Do NOT dispose TextEditingControllers here.
    // Getx lifecycle can call onClose before the widget tree is fully
    // torn down, causing 'TextEditingController used after dispose' errors.
    super.onClose();
  }
}
