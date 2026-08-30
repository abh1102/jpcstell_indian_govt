import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/change_password_service.dart';
import '../../../app/services/storage_service.dart';

class ChangePasswordController extends GetxController {
  // Text controllers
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

  // =========================
  // CHANGE PASSWORD
  // =========================

  Future<void> changePassword() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final currentPassword = currentPasswordController.text.trim();
      final newPassword = newPasswordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      print('========== CHANGE PASSWORD ==========');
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
        password: newPassword,
      );

      print('✅ CHANGE PASSWORD SUCCESS');
      print('Response: $response');

      final message = response['message'] as String? ?? 'Password changed successfully';

      Get.snackbar(
        'Success',
        message,
        snackPosition: SnackPosition.TOP,
      );

      // Clear the fields
      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();

      // Go back to profile
      Get.back();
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
