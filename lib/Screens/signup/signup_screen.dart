import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/login/widgets/loginFields.dart';
import 'package:jpcstell/Screens/signup/widgets/purpose_picker.dart';

import 'signup_controller.dart';


class SignupScreen extends GetView<SignupController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),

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

                // =========================
                // TITLE
                // =========================

                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF071A41),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Register to continue',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF17233D),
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
                  hintText: 'Company Name (optional)',
                  prefixIcon: Icons.business_outlined,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // =========================
                // GST NUMBER
                // =========================

                AppTextField(
                  controller: controller.gstNumberController,
                  hintText: 'GST Number (optional)',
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
                  hintText: 'PAN Number (optional)',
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
                  hintText: 'State (optional)',
                  prefixIcon: Icons.location_city_outlined,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // =========================
                // ADDRESS
                // =========================

                AppTextField(
                  controller: controller.addressController,
                  hintText: 'Address (optional)',
                  prefixIcon: Icons.location_on_outlined,
                  textInputAction: TextInputAction.next,
                  maxLines: 2,
                ),

                const SizedBox(height: 12),

                // =========================
                // PURPOSE
                // =========================

                AppTextField(
                  controller: controller.purposeController,
                  hintText: 'Select Purpose',
                  prefixIcon: Icons.work_outline,
                  readOnly: true,
                  textInputAction: TextInputAction.next,

                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: Color(0xFF5B6475),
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

                // =========================
                // PASSWORD
                // =========================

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

                        color: const Color(0xFF5B6475),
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
                    hintText: 'GST Document (optional)',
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
                                color: Color(0xFF0645C2),
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.attach_file,
                            color: Color(0xFF5B6475),
                          ),

                    onTap: controller.pickGstDocument,
                  ),
                ),

                const SizedBox(height: 28),

                // =========================
                // SEND OTP / REGISTER BUTTON
                // =========================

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
                        backgroundColor: const Color(0xFF0645C2),

                        disabledBackgroundColor:
                            const Color(0xFF6D91D8),

                        foregroundColor: Colors.white,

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
                                color: Colors.white,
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

                // =========================
                // DIVIDER
                // =========================

                const Divider(
                  color: Color(0xFFE7EAF0),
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
                        color: Color(0xFF17233C),
                      ),
                    ),

                    GestureDetector(
                      onTap: controller.goToLogin,

                      child: const Text(
                        'Login',

                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0645C2),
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
      backgroundColor: Colors.white,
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
