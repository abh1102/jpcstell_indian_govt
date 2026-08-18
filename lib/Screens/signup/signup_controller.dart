import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/otp_service.dart';
import '../../app/services/register_service.dart';
import '../../app/storage/otp_storage.dart';
import '../../routes/app_routes.dart';

class SignupController extends GetxController {
  // Controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final contactController = TextEditingController();
  final purposeController = TextEditingController();
  final passwordController = TextEditingController();

  // Additional fields shown for registration
  final companyNameController = TextEditingController();
  final gstNumberController = TextEditingController();
  final panNumberController = TextEditingController();
  final stateController = TextEditingController();
  final addressController = TextEditingController();

  final isOtpVerified = false.obs;

  // Selected GST document for upload
  final gstDocument = Rxn<PlatformFile>();
  final gstDocumentNameController = TextEditingController();
  final isPickingDocument = false.obs;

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
    print('========== SEND OTP CLICKED ==========');

    _submittedOnce = true;

    if (!formKey.currentState!.validate()) {
      print('❌ FORM VALIDATION FAILED');
      return;
    }

    try {
      isLoading.value = true;

      final email = emailController.text.trim();

      print('📧 Email: $email');

      final response = await OtpService().sendOtp(email);

      print('✅ OTP API SUCCESS');
      print('OTP: ${response.otp}');

      await OtpStorage.saveOtp(
        email: email,
        otp: response.otp,
      );

      Get.snackbar(
        'OTP Sent',
        response.message.isEmpty
            ? 'OTP has been sent to your Email'
            : response.message,
        snackPosition: SnackPosition.TOP,
      );

      Get.toNamed(AppRoutes.verifyOtp);
    } catch (e, stackTrace) {
      print('❌ SEND OTP ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickGstDocument() async {
    try {
      isPickingDocument.value = true;

      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
        // Loads the file into memory on web, where no local path exists.
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.single;

        gstDocument.value = file;
        gstDocumentNameController.text = file.name;

        print('✅ GST DOCUMENT SELECTED');
        print('Name: ${gstDocument.value?.name}');
        print('Path: ${gstDocument.value?.path}');

        if (_submittedOnce) {
          formKey.currentState?.validate();
        }
      }
    } catch (e, stackTrace) {
      print('❌ GST DOCUMENT PICK ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');
    } finally {
      isPickingDocument.value = false;
    }
  }

  Future<void> register() async {
    print('========== REGISTER CLICKED ==========');

    _submittedOnce = true;

    if (!isOtpVerified.value) {
      print('❌ OTP NOT VERIFIED');
      return;
    }

    if (!formKey.currentState!.validate()) {
      print('❌ REGISTER FORM VALIDATION FAILED');
      return;
    }

    try {
      isLoading.value = true;

      final response = await RegisterService().register(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        contactNo: contactController.text.trim(),
        password: passwordController.text,
        gstNumber: gstNumberController.text.trim(),
        address: addressController.text.trim(),
        panNumber: panNumberController.text.trim(),
        state: stateController.text.trim(),
        companyName: companyNameController.text.trim(),
        gstDocument: gstDocument.value,
      );

      print('✅ REGISTER API SUCCESS');
      print('Message: ${response.message}');
      print('Success: ${response.success}');

      Get.snackbar(
        response.success ? 'Registered' : 'Failed',
        response.message,
        snackPosition: SnackPosition.TOP,
      );

      if (response.success) {
        await OtpStorage.clear();

        Get.offAllNamed(AppRoutes.home);
      }
    } on DioException catch (e) {
      print('❌ REGISTER DIO ERROR');
      print('Error: $e');

      var message = 'Something went wrong. Please try again.';

      final data = e.response?.data;

      if (data is Map<String, dynamic>) {
        final serverMessage =
            data['message'] ?? data['detail'] ?? data['error'];

        if (serverMessage is String && serverMessage.isNotEmpty) {
          message = serverMessage;
        }
      } else if (e.response?.statusCode != null) {
        message =
            'Registration failed (HTTP ${e.response!.statusCode}). '
            'Please try again.';
      }

      Get.snackbar(
        'Failed',
        message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, stackTrace) {
      print('❌ REGISTER ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      Get.snackbar(
        'Failed',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void markOtpVerified() {
    isOtpVerified.value = true;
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
    companyNameController.dispose();
    gstNumberController.dispose();
    panNumberController.dispose();
    stateController.dispose();
    addressController.dispose();
    gstDocumentNameController.dispose();

    super.onClose();
  }
}
