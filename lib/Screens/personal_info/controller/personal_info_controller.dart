import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/profile_service.dart';
import '../../../app/services/storage_service.dart';

class PersonalInfoController extends GetxController {
  // ── Services ─────────────────────────────────────────────────
  final StorageService _storageService = StorageService();
  final ProfileService _profileService = ProfileService();

  // ── Reactive user data ───────────────────────────────────────
  final fullName = ''.obs;
  final email = ''.obs;
  final contactNo = ''.obs;
  final companyName = ''.obs;
  final gstNumber = ''.obs;
  final panNumber = ''.obs;
  final state = ''.obs;
  final address = ''.obs;
  final profileImage = ''.obs;
  final role = ''.obs;
// ── Subscription data ───────────────────────────────────────
  final subscriptionTitle = ''.obs;
  final subscriptionSubtitle = ''.obs;
  final subscriptionPrice = ''.obs;
  final subscriptionBaseAmount = ''.obs;
  final subscriptionVariableAmount = ''.obs;
  final subscriptionPlanType = ''.obs;
  final subscriptionPaymentMode = ''.obs;
  final subscriptionFeatures = <String>[].obs;
  // ── Edit mode ────────────────────────────────────────────────
  final isEditMode = false.obs;
  final isLoading = false.obs;
  final isProfileLoading = true.obs;

  // ── Text Editing Controllers for edit mode ───────────────────
  late TextEditingController fullNameController;
  late TextEditingController emailController;
  late TextEditingController contactNoController;
  late TextEditingController companyNameController;
  late TextEditingController gstNumberController;
  late TextEditingController panNumberController;
  late TextEditingController stateController;
  late TextEditingController addressController;

  // ── Init ─────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _initControllers();
    fetchProfile();
  }

  void _initControllers() {
    fullNameController = TextEditingController();
    emailController = TextEditingController();
    contactNoController = TextEditingController();
    companyNameController = TextEditingController();
    gstNumberController = TextEditingController();
    panNumberController = TextEditingController();
    stateController = TextEditingController();
    addressController = TextEditingController();
  }

  // ── Fetch Profile from API ───────────────────────────────────
  Future<void> fetchProfile() async {
    try {
      isProfileLoading.value = true;

      final data = await _profileService.getProfile(
        userId: _storageService.userId,
      );

      // Update reactive values from API response
      fullName.value = data['full_name']?.toString() ?? '';
      email.value = data['email']?.toString() ?? '';
      contactNo.value = data['contact_no']?.toString() ?? '';
      companyName.value = data['company_name']?.toString() ?? '';
      gstNumber.value = data['gst_number']?.toString() ?? '';
      panNumber.value = data['pan_number']?.toString() ?? '';
      state.value = data['state']?.toString() ?? '';
      address.value = data['address']?.toString() ?? '';
      role.value = data['role']?.toString() ?? '';
// ── Subscription ─────────────────────────────────────────────
      final subscription = data['subscription'];

      if (subscription != null &&
          subscription is Map<String, dynamic>) {
        subscriptionTitle.value =
            subscription['title']?.toString() ?? '';

        subscriptionSubtitle.value =
            subscription['subtitle']?.toString() ?? '';

        subscriptionPrice.value =
            subscription['price']?.toString() ?? '';

        subscriptionBaseAmount.value =
            subscription['base_amount']?.toString() ?? '';

        subscriptionVariableAmount.value =
            subscription['variable_amount']?.toString() ?? '';

        subscriptionPlanType.value =
            subscription['plan_type']?.toString() ?? '';

        subscriptionPaymentMode.value =
            subscription['payment_mode']?.toString() ?? '';

        final features = subscription['features'];

        if (features is List) {
          subscriptionFeatures.assignAll(
            features.map((e) => e.toString()).toList(),
          );
        } else if (features is String) {
          subscriptionFeatures.assignAll(
            features
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
          );
        }
      } else {
        // No subscription
        subscriptionTitle.value = '';
        subscriptionSubtitle.value = '';
        subscriptionPrice.value = '';
        subscriptionBaseAmount.value = '';
        subscriptionVariableAmount.value = '';
        subscriptionPlanType.value = '';
        subscriptionPaymentMode.value = '';
        subscriptionFeatures.clear();
      }
      // Persist to local storage
      await _storageService.saveUserDetails({
        'id': _storageService.userId,
        'full_name': fullName.value,
        'email': email.value,
        'contact_no': contactNo.value,
        'company_name': companyName.value,
        'gst_number': gstNumber.value,
        'pan_number': panNumber.value,
        'state': state.value,
        'address': address.value,
        'role': role.value,
      });

      // Sync text controllers
      _syncControllersWithValues();
    } on DioException catch (e) {
      print('❌ FETCH PROFILE DIO ERROR');
      print('Error: ${e.message}');
      print('Status: ${e.response?.statusCode}');

      // Fall back to local storage
      _loadFromStorage();
    } catch (e, stackTrace) {
      print('❌ FETCH PROFILE UNKNOWN ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');

      // Fall back to local storage
      _loadFromStorage();
    } finally {
      isProfileLoading.value = false;
    }
  }

  void _loadFromStorage() {
    fullName.value = _storageService.fullName;
    email.value = _storageService.email;
    contactNo.value = _storageService.contactNo;
    companyName.value = _storageService.companyName;
    gstNumber.value = _storageService.gstNumber;
    panNumber.value = _storageService.panNumber;
    state.value = _storageService.state;
    address.value = _storageService.address;
    profileImage.value = _storageService.profileImage;
    role.value = _storageService.role;

    _syncControllersWithValues();
  }

  void _syncControllersWithValues() {
    fullNameController.text = fullName.value;
    emailController.text = email.value;
    contactNoController.text = contactNo.value;
    companyNameController.text = companyName.value;
    gstNumberController.text = gstNumber.value;
    panNumberController.text = panNumber.value;
    stateController.text = state.value;
    addressController.text = address.value;
  }

  // ── Toggle Edit Mode ─────────────────────────────────────────
  void toggleEditMode() {
    if (isEditMode.value) {
      // Exiting edit mode - sync controllers with current values (cancel)
      _syncControllersWithValues();
    }
    isEditMode.value = !isEditMode.value;
  }

  // ── Save Profile ─────────────────────────────────────────────
  Future<void> saveProfile() async {
    try {
      isLoading.value = true;

      print('========== UPDATE PROFILE ==========');
      print('User ID: ${_storageService.userId}');

      await _profileService.updateProfile(
        userId: _storageService.userId,
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        contactNo: contactNoController.text.trim(),
        companyName: companyNameController.text.trim(),
        gstNumber: gstNumberController.text.trim(),
        panNumber: panNumberController.text.trim(),
        state: stateController.text.trim(),
        address: addressController.text.trim(),
      );

      print('✅ UPDATE PROFILE SUCCESS');

      // Re-fetch profile from API to get the latest data
      await fetchProfile();

      // Exit edit mode
      isEditMode.value = false;

      Get.snackbar(
        'Success',
        'Profile updated successfully',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } on DioException catch (e) {
      print('❌ UPDATE PROFILE DIO ERROR');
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
      print('❌ UPDATE PROFILE UNKNOWN ERROR');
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

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    contactNoController.dispose();
    companyNameController.dispose();
    gstNumberController.dispose();
    panNumberController.dispose();
    stateController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
