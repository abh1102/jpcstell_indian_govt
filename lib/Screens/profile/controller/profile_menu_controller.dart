import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/profile_menu_item_model.dart';

class ProfileMenuController extends GetxController {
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

    ProfileMenuItemModel(
      icon: Icons.business_outlined,
      title: 'My Organisation',
    ),

    ProfileMenuItemModel(
      icon: Icons.card_membership_outlined,
      title: 'My Subscriptions',
    ),

    ProfileMenuItemModel(
      icon: Icons.description_outlined,
      title: 'Saved Reports',
    ),

    ProfileMenuItemModel(
      icon: Icons.support_agent_outlined,
      title: 'Support Tickets',
    ),

    ProfileMenuItemModel(
      icon: Icons.notifications_none_rounded,
      title: 'Notification Settings',
    ),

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
  // MENU TAP
  // ----------------------------------------------------------

  void onMenuTap(int index) {
    if (menuItems[index].isLogout) {
      confirmLogout();
      return;
    }

    // TODO:
    // Later navigate to the corresponding screen here, e.g.
    // Get.toNamed(AppRoutes.personalInformation);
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
      ),
    );
  }

  void logout() {
    // TODO: Add logout logic here (clear session, go to login, etc.)
  }
}
