import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/login/widgets/loginFields.dart';
import 'package:jpcstell/Screens/signup/widgets/purpose_picker.dart';

import '../../core/constants/app_colors.dart';
import 'signup_controller.dart';


class SignupScreen extends GetView<SignupController> {
  const SignupScreen({super.key});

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

          child: Form(
            key: controller.formKey,

            child: Column(
              children: [
// =====================================================
// JPC HEADER - CENTERED ON ALL DEVICES
// =====================================================

                SizedBox(
                  width: double.infinity,
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // =================================================
                        // JPC LOGO
                        // =================================================

                        SizedBox(
                          width: 60,
                          height: 60,
                          child: Center(
                            child: Image.asset(
                              'assets/images/jpc.png',
                              width: 60,
                              height: 60,
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        // =================================================
                        // JPC TEXT
                        // =================================================

                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Joint Plant Committee',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize:
                                MediaQuery.of(context).size.width < 360
                                    ? 19
                                    : 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Ministry of Steel, Government of India',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize:
                                MediaQuery.of(context).size.width < 360
                                    ? 12
                                    : 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                const SizedBox(height: 10),

                // =========================
                // TITLE
                // =========================

                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Register to continue',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textBodyAlt,
                  ),
                ),

                const SizedBox(height: 30),

                // =========================
                // FULL NAME
                // =========================

                AppTextField(
                  controller: controller.fullNameController,
                  hintText: 'Full Name',
                  prefixIcon: Icons.person_outline,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter full name';
                    }

                    if (value.trim().length < 3) {
                      return 'Name must be at least 3 characters';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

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
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter email';
                    }

                    final emailPattern =
                        RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

                    if (!emailPattern.hasMatch(value.trim())) {
                      return 'Please enter a valid email';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // =========================
                // CONTACT NUMBER
                // =========================

                AppTextField(
                  controller: controller.contactController,
                  hintText: 'Contact Number',
                  prefixIcon: Icons.phone_android_outlined,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter contact number';
                    }

                    final contactPattern = RegExp(r'^\d{10}$');

                    if (!contactPattern.hasMatch(value.trim())) {
                      return 'Enter a valid 10-digit mobile number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // =========================
                // COMPANY NAME
                // =========================

                AppTextField(
                  controller: controller.companyNameController,
                  hintText: 'Company Name',
                  prefixIcon: Icons.business_outlined,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // =========================
                // GST NUMBER
                // =========================

                AppTextField(
                  controller: controller.gstNumberController,
                  hintText: 'GST Number',
                  prefixIcon: Icons.receipt_long_outlined,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    final text = (value ?? '').trim();

                    if (text.isEmpty) {
                      return null;
                    }

                    final gstPattern =
                        RegExp(r'^[0-9A-Z]{15}$');

                    if (!gstPattern.hasMatch(text.toUpperCase())) {
                      return 'Enter a valid 15-character GST number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // =========================
                // PAN NUMBER
                // =========================

                AppTextField(
                  controller: controller.panNumberController,
                  hintText: 'PAN Number',
                  prefixIcon: Icons.badge_outlined,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    final text = (value ?? '').trim();

                    if (text.isEmpty) {
                      return null;
                    }

                    final panPattern =
                        RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');

                    if (!panPattern.hasMatch(text.toUpperCase())) {
                      return 'Enter a valid 10-character PAN number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // =========================
                // STATE
                // =========================

                AppTextField(
                  controller: controller.stateController,
                  hintText: 'State',
                  prefixIcon: Icons.location_city_outlined,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),
                AppTextField(
                  controller: controller.addressController,
                  hintText: 'Address',
                  prefixIcon: Icons.location_on_outlined,
                  textInputAction: TextInputAction.next,
                  maxLines: 2,
                ),

                const SizedBox(height: 12),

                AppTextField(
                  controller: controller.purposeController,
                  hintText: 'Select Purpose',
                  prefixIcon: Icons.work_outline,
                  readOnly: true,
                  textInputAction: TextInputAction.next,

                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.iconMedium,
                  ),

                  onTap: () => _showPurposePicker(context),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please select a purpose';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),
                Obx(
                  () => AppTextField(
                    controller: controller.passwordController,
                    hintText: 'Password',
                    prefixIcon: Icons.lock_outline,
                    obscureText: controller.isPasswordHidden.value,

                    textInputAction: TextInputAction.done,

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
                        return 'Please enter password';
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
                // GST DOCUMENT
                // =========================

                Obx(
                  () => AppTextField(
                    controller: controller.gstDocumentNameController,
                    hintText: 'GST Document',
                    prefixIcon: Icons.upload_file_outlined,
                    readOnly: true,
                    textInputAction: TextInputAction.next,

                    suffixIcon: controller.isPickingDocument.value
                        ? const Padding(
                            padding: EdgeInsets.all(14),
                            child: SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.attach_file,
                            color: AppColors.iconMedium,
                          ),

                    onTap: controller.pickGstDocument,
                  ),
                ),

                const SizedBox(height: 28),

                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : (controller.isOtpVerified.value
                                ? controller.register
                                : controller.sendOtp),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,

                        disabledBackgroundColor:
                            AppColors.primaryDisabled,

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
                          : Text(
                              controller.isOtpVerified.value
                                  ? 'Register'
                                  : 'Send OTP',

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),


                const Divider(
                  color: AppColors.dividerLogin,
                ),

                const SizedBox(height: 22),

                // =========================
                // LOGIN
                // =========================

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      'Already have an account? ',

                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textBody,
                      ),
                    ),

                    GestureDetector(
                      onTap: controller.goToLogin,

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
          ),
        ),
      ),
    );
  }

  Future<void> _showPurposePicker(BuildContext context) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.white,
      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (_) => PurposePickerSheet(
        selected: controller.selectedPurpose,
      ),
    );

    if (selected != null) {
      controller.selectPurpose(selected);
    }
  }
}
