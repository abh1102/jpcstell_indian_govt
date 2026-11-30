import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/login/widgets/loginFields.dart';
import 'package:jpcstell/Screens/login/widgets/privacy_policy_screen.dart';
import 'package:jpcstell/Screens/login/widgets/socialloginbutton.dart';

import '../../core/constants/app_colors.dart';
import 'logi_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive sizes for different devices
    final bool isSmallDevice = screenWidth < 360;

    final double titleFontSize = isSmallDevice ? 19 : 22;
    final double subtitleFontSize = isSmallDevice ? 12 : 14;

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
                const SizedBox(height: 80),

                // =====================================================
                // JPC HEADER
                // =====================================================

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
                                fontSize: screenWidth < 360 ? 19 : 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Ministry of Steel, Government of India',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: screenWidth < 360 ? 12 : 14,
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

                const SizedBox(height: 50),

                // =====================================================
                // WELCOME
                // =====================================================

                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Login to continue',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textBodyAlt,
                  ),
                ),

                const SizedBox(height: 30),

                // =====================================================
                // MOBILE / EMAIL
                // =====================================================

                AppTextField(
                  controller: controller.emailController,
                  hintText: 'Mobile Number / Email',
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter mobile number or email';
                    }

                    final input = value.trim();

                    // Email validation
                    if (input.contains('@')) {
                      final emailPattern =
                      RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

                      if (!emailPattern.hasMatch(input)) {
                        return 'Please enter a valid email address';
                      }

                      return null;
                    }

                    // Mobile validation
                    final contactPattern = RegExp(r'^\d{10}$');

                    if (!contactPattern.hasMatch(input)) {
                      return 'Please enter a valid 10-digit mobile number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // =====================================================
                // PASSWORD
                // =====================================================

                Obx(
                      () => AppTextField(
                    controller: controller.passwordController,
                    hintText: 'Password',
                    prefixIcon: Icons.lock_outline,

                    obscureText:
                    controller.isPasswordHidden.value,

                    textInputAction: TextInputAction.done,

                    suffixIcon: IconButton(
                      onPressed:
                      controller.togglePasswordVisibility,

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

                // =====================================================
                // REMEMBER + FORGOT PASSWORD
                // =====================================================

                Row(
                  children: [
                    Obx(
                          () => SizedBox(
                        width: 25,
                        height: 25,

                        child: Checkbox(
                          value: controller.rememberMe.value,

                          onChanged: (_) {
                            controller.toggleRememberMe();
                          },

                          activeColor: AppColors.primary,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 7),

                    const Text(
                      'Remember Me',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textMedium,
                      ),
                    ),

                    const Spacer(),

                    GestureDetector(
                      onTap: controller.forgotPassword,

                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Obx(
                      () => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: controller.isPolicyAccepted.value,
                          onChanged: (value) {
                            controller.togglePolicyAcceptance(value ?? false);
                          },
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'I agree to the ',
                              style: TextStyle(fontSize: 13),
                            ),

                            GestureDetector(
                              onTap: () {
                                showTermsDialog(context);
                              },
                              child: Text(
                                'Terms & Conditions',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),

                            const Text(' and '),

                            GestureDetector(
                              onTap: () {
                                Get.to(() => const PrivacyPolicyScreen());
                              },
                              child: Text(
                                'Privacy Policy',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
                // =====================================================
                // LOGIN BUTTON
                // =====================================================


                Obx(
                      () => SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: (controller.isLoading.value ||
                          !controller.isPolicyAccepted.value)
                          ? null
                          : controller.login,

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        AppColors.primary,

                        disabledBackgroundColor:
                        AppColors.primaryDisabled,

                        foregroundColor:
                        AppColors.white,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(10),
                        ),
                      ),

                      child: controller.isLoading.value
                          ? const SizedBox(
                        width: 22,
                        height: 22,

                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                          : const Text(
                        'Login',

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // =====================================================
                // SOCIAL LOGIN
                // =====================================================

                /*
                const Text(
                  'or continue with',

                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textMuted,
                  ),
                ),

                const SizedBox(height: 22),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,

                  children: [
                    SocialLoginButton(
                      icon: Icons.g_mobiledata,
                      label: 'Google',
                      onTap:
                          controller.loginWithGoogle,
                    ),

                    SocialLoginButton(
                      icon:
                          Icons.phone_android_outlined,
                      label: 'OTP',
                      onTap:
                          controller.loginWithOtp,
                    ),

                    SocialLoginButton(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      onTap:
                          controller.loginWithEmail,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Divider(
                  color: AppColors.dividerLogin,
                ),

                const SizedBox(height: 22),
                */

                // =====================================================
                // REGISTER
                // =====================================================

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    const Text(
                      'New user? ',

                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textBody,
                      ),
                    ),

                    GestureDetector(
                      onTap: controller.register,

                      child: const Text(
                        'Register Now',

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
  void showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terms & Conditions'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '1. Use of JPC data, reports, or publications by individuals '
                    'or organisations who receive such material from sources other '
                    'than directly from JPC shall be entirely at the responsibility '
                    'of the respective users.',
              ),
              SizedBox(height: 12),
              Text(
                '2. Reproduction or use of JPC data appearing in any of its '
                    'reports or publications requires prior written permission from JPC. '
                    'Please refer to the Copyright / Privacy Policy for further details.',
              ),
              SizedBox(height: 12),
              Text(
                '3. Information regarding JPC reports and publications available '
                    'on a subscription basis can be found in the Subscription Manual '
                    'available under the Download section of the website.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}