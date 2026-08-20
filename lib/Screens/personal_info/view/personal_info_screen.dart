import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/personal_info_controller.dart';

class PersonalInfoScreen extends GetView<PersonalInfoController> {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Personal Information',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              // ── Profile Header ──────────────────────────────────
              _buildProfileHeader(),

              const SizedBox(height: 16),

              // ── Personal Details Card ───────────────────────────
              _buildDetailsCard(),

              const SizedBox(height: 16),

              // ── Organisation Details Card ───────────────────────
              _buildOrganisationCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PROFILE HEADER (avatar + name + email)
  // ============================================================

  Widget _buildProfileHeader() {
    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            // Avatar
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFD6E4F0),
              ),
              child: const Icon(
                Icons.person_rounded,
                size: 44,
                color: Color(0xFF4A7DAB),
              ),
            ),

            const SizedBox(height: 12),

            // Full Name
            Text(
              controller.fullName.value.isNotEmpty
                  ? controller.fullName.value
                  : 'N/A',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A2536),
              ),
            ),

            const SizedBox(height: 4),

            // Email
            Text(
              controller.email.value.isNotEmpty
                  ? controller.email.value
                  : 'N/A',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF667788),
              ),
            ),

            const SizedBox(height: 2),

            // Phone
            Text(
              controller.contactNo.value.isNotEmpty
                  ? controller.contactNo.value
                  : 'N/A',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF667788),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PERSONAL DETAILS CARD
  // ============================================================

  Widget _buildDetailsCard() {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(
              'Personal Details',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A2536),
              ),
            ),
          ),

          const Divider(
            height: 1,
            thickness: 0.5,
            color: Color(0xFFE7EBF0),
          ),

          Obx(() => _infoRow(
                label: 'Full Name',
                value: controller.fullName.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'Email',
                value: controller.email.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'Contact No.',
                value: controller.contactNo.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'PAN Number',
                value: controller.panNumber.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'State',
                value: controller.state.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'Address',
                value: controller.address.value,
              )),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ============================================================
  // ORGANISATION DETAILS CARD
  // ============================================================

  Widget _buildOrganisationCard() {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(
              'Organisation Details',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A2536),
              ),
            ),
          ),

          const Divider(
            height: 1,
            thickness: 0.5,
            color: Color(0xFFE7EBF0),
          ),

          Obx(() => _infoRow(
                label: 'Company Name',
                value: controller.companyName.value,
              )),
          _divider(),
          Obx(() => _infoRow(
                label: 'GST Number',
                value: controller.gstNumber.value,
              )),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ============================================================
  // HELPERS
  // ============================================================

  Widget _infoRow({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF7D858F),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Value
          Expanded(
            child: Text(
              value.isNotEmpty ? value : '—',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2536),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.only(left: 16, right: 16),
      child: Divider(
        height: 1,
        thickness: 0.5,
        color: Color(0xFFE9EDF2),
      ),
    );
  }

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
}
