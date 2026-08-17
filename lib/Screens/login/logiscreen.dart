import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/login/widgets/loginFields.dart';

import 'package:jpcstell/Screens/login/widgets/socialloginbutton.dart';

import 'logi_controller.dart';



class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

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

                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF071A41),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Login to continue',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF17233D),
                  ),
                ),

                const SizedBox(height: 30),

                // =========================
                // MOBILE / EMAIL
                // =========================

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

                    // If it contains '@', validate as an email address.
                    if (input.contains('@')) {
                      final emailPattern =
                          RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

                      if (!emailPattern.hasMatch(input)) {
                        return 'Please enter a valid email address';
                      }

                      return null;
                    }

                    // Otherwise, validate as a 10-digit mobile number.
                    final contactPattern = RegExp(r'^\d{10}$');

                    if (!contactPattern.hasMatch(input)) {
                      return 'Please enter a valid 10-digit mobile number';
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
                // REMEMBER + FORGOT
                // =========================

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

                          activeColor:
                          const Color(0xFF0645C2),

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
                        color: Color(0xFF33415C),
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
                          color: Color(0xFF0645C2),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // =========================
                // LOGIN BUTTON
                // =========================

                Obx(
                      () => SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.login,

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFF0645C2),

                        disabledBackgroundColor:
                        const Color(0xFF6D91D8),

                        foregroundColor: Colors.white,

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
                          color: Colors.white,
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

                const SizedBox(height: 36),

                // =========================
                // OR
                // =========================

                const Text(
                  'or continue with',

                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF27334A),
                  ),
                ),

                const SizedBox(height: 22),

                // =========================
                // SOCIAL LOGIN
                // =========================

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SocialLoginButton(
                          icon: Icons.g_mobiledata,
                          label: 'Google',
                          onTap: controller.loginWithGoogle,
                        ),

                        SocialLoginButton(
                          icon: Icons.phone_android_outlined,
                          label: 'OTP',
                          onTap: controller.loginWithOtp,
                        ),

                        SocialLoginButton(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          onTap: controller.loginWithEmail,
                        ),
                      ],
                    ),
                  ],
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
                // REGISTER
                // =========================

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    const Text(
                      'New user? ',

                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF17233C),
                      ),
                    ),

                    GestureDetector(
                      onTap: controller.register,

                      child: const Text(
                        'Register Now',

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
}