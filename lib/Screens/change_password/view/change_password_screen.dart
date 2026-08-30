import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../login/widgets/loginFields.dart';
import '../controller/change_password_controller.dart';

class ChangePasswordScreen extends GetView<ChangePasswordController> {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,

      appBar: AppBar(
        backgroundColor: AppColors.bgLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.textDark,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Change Password',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,
      ),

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

                const SizedBox(height: 20),

                // =========================
                // LOCK ICON
                // =========================

                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceIcon,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Change Your Password',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Enter your email and current password to set a new one',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textBodyAlt,
                  ),
                ),

                const SizedBox(height: 35),

                // =========================
                // EMAIL
                // =========================

                AppTextField(
                  controller: controller.emailController,
                  hintText: 'Email',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,

                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }

                    if (!GetUtils.isEmail(value)) {
                      return 'Please enter a valid email';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // =========================
                // CURRENT PASSWORD
                // =========================

                Obx(
                  () => AppTextField(
                    controller: controller.currentPasswordController,
                    hintText: 'Current Password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: controller.isCurrentPasswordHidden.value,

                    textInputAction: TextInputAction.next,

                    suffixIcon: IconButton(
                      onPressed: controller.toggleCurrentPasswordVisibility,

                      icon: Icon(
                        controller.isCurrentPasswordHidden.value
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,

                        color: AppColors.iconMedium,
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your current password';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // =========================
                // NEW PASSWORD
                // =========================

                Obx(
                  () => AppTextField(
                    controller: controller.newPasswordController,
                    hintText: 'New Password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: controller.isNewPasswordHidden.value,

                    textInputAction: TextInputAction.next,

                    suffixIcon: IconButton(
                      onPressed: controller.toggleNewPasswordVisibility,

                      icon: Icon(
                        controller.isNewPasswordHidden.value
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,

                        color: AppColors.iconMedium,
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a new password';
                      }

                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // =========================
                // CONFIRM PASSWORD
                // =========================

                Obx(
                  () => AppTextField(
                    controller: controller.confirmPasswordController,
                    hintText: 'Confirm New Password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: controller.isConfirmPasswordHidden.value,

                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => controller.changePassword(),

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
                        return 'Please confirm your new password';
                      }

                      if (value != controller.newPasswordController.text) {
                        return 'Passwords do not match';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 35),

                // =========================
                // CHANGE PASSWORD BUTTON
                // =========================

                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.changePassword,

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
                              'Change Password',

                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
