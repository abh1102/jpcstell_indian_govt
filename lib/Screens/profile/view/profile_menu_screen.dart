import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/profile_menu_controller.dart';
import '../widgets/profile_menu_item.dart';

class ProfileMenuScreen extends GetView<ProfileMenuController> {
  const ProfileMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              // =====================================================
              // PROFILE HEADER
              // =====================================================
              _buildProfileHeader(),

              const SizedBox(height: 12),

              // =====================================================
              // MENU
              // =====================================================
              _buildMenuList(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PROFILE HEADER
  // ============================================================

  Widget _buildProfileHeader() {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: _cardDecoration(),
        child: Row(
          children: [

            // Profile Image
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE7EDF5),
              ),
              child: const Icon(
                Icons.person_rounded,
                size: 32,
                color: Color(0xFF65758B),
              ),
            ),

            const SizedBox(width: 12),

            // User Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.userName.value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF222222),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    controller.userEmail.value,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF666666),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    controller.userPhone.value,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF666666),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // MENU LIST
  // ============================================================

  Widget _buildMenuList() {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration(),
      child: Column(
        children: [
          for (var index = 0; index < controller.menuItems.length; index++) ...[
            if (index > 0) _divider(),

            ProfileMenuItem(
              icon: controller.menuItems[index].icon,
              title: controller.menuItems[index].title,
              isLogout: controller.menuItems[index].isLogout,
              onTap: () => controller.onMenuTap(index),
            ),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // HELPERS
  // ============================================================

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: const Color(0xFFE5E9EF),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.only(left: 48),
      child: Divider(
        height: 1,
        thickness: 0.6,
        color: Color(0xFFE9EDF2),
      ),
    );
  }
}
