import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../model/profile_menu_item_model.dart';

class ProfileMenuController extends GetxController {
  // ----------------------------------------------------------
  // SERVICES
  // ----------------------------------------------------------

  final StorageService _storageService = StorageService();

  // ----------------------------------------------------------
  // USER PROFILE
  // ----------------------------------------------------------

  final userName = 'User Name'.obs;
  final userEmail = 'user@sample.gov.in'.obs;
  final userPhone = '+91 98765 43210'.obs;

  // ----------------------------------------------------------
  // MENU ITEMS
  // ----------------------------------------------------------

  final menuItems = <ProfileMenuItemModel>[
    ProfileMenuItemModel(
      icon: Icons.person_outline_rounded,
      title: 'Personal Information',
    ),

    // ProfileMenuItemModel(
    //   icon: Icons.business_outlined,
    //   title: 'My Organisation',
    // ),

    // ProfileMenuItemModel(
    //   icon: Icons.card_membership_outlined,
    //   title: 'My Subscriptions',
    // ),

    ProfileMenuItemModel(
      icon: Icons.description_outlined,
      title: 'Saved Reports',
    ),
    //
    // ProfileMenuItemModel(
    //   icon: Icons.support_agent_outlined,
    //   title: 'Support Tickets',
    // ),
    //
    // ProfileMenuItemModel(
    //   icon: Icons.notifications_none_rounded,
    //   title: 'Notification Settings',
    // ),

    ProfileMenuItemModel(
      icon: Icons.lock_outline_rounded,
      title: 'Change Password',
    ),

    ProfileMenuItemModel(
      icon: Icons.logout_rounded,
      title: 'Logout',
      isLogout: true,
    ),
  ];

  // ----------------------------------------------------------
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();
    _loadUserProfile();
  }

  void _loadUserProfile() {
    userName.value = _storageService.fullName.isNotEmpty
        ? _storageService.fullName
        : _storageService.displayName;
    userEmail.value = _storageService.email.isNotEmpty
        ? _storageService.email
        : 'user@sample.gov.in';
    userPhone.value = _storageService.contactNo.isNotEmpty
        ? _storageService.contactNo
        : '+91 98765 43210';
  }

  // ----------------------------------------------------------
  // MENU TAP
  // ----------------------------------------------------------

  void onMenuTap(int index) {
    if (menuItems[index].isLogout) {
      confirmLogout();
      return;
    }

    // Navigate based on menu item
    switch (index) {
      case 0: // Personal Information
        navigateToPi();
        break;
      case 1: // My Organisation
        navigateToSavedReports();
        break;
      case 2: // My Subscriptions
        break;
      case 3: // Saved Reports
        navigateToSavedReports();
        break;
      case 4: // Support Tickets
        // TODO: Navigate to support tickets
        break;
      case 5: // Notification Settings
        // TODO: Navigate to notification settings
        break;
      case 6: // Change Password
        // TODO: Navigate to change password
        break;
    }
  }

  // ----------------------------------------------------------
  // LOGOUT
  // ----------------------------------------------------------

  void confirmLogout() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Logout',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'Are you sure you want to logout?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              logout();
            },
            child: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.red,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.blue,

      ),
    );
  }

  void logout() async {
    await _storageService.clearAll();
    Get.offAllNamed(AppRoutes.login);
  }
  void navigateToPi() async{
    Get.toNamed(AppRoutes.personalInfo);
  }

  void navigateToSavedReports() {
    Get.toNamed(AppRoutes.savedReports);
  }
}
