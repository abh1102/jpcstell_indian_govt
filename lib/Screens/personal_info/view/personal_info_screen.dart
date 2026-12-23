import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/state_dropdown.dart';
import '../../signup/widgets/purpose_picker.dart';
import '../controller/personal_info_controller.dart';

class PersonalInfoScreen extends GetView<PersonalInfoController> {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: false,

        // Back button
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),

        title: const Text(
          'Personal Information',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),

        actions: [
          // Edit / Save button (hidden while profile is loading)
          Obx(() {
            if (controller.isProfileLoading.value) {
              return const SizedBox.shrink();
            }

            if (controller.isLoading.value) {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.white,
                  ),
                ),
              );
            }

            return TextButton(
              onPressed: () {
                if (controller.isEditMode.value) {
                  controller.saveProfile();
                } else {
                  controller.toggleEditMode();
                }
              },
              child: Text(
                controller.isEditMode.value ? 'Save' : 'Edit',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isProfileLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            );
          }

          return SingleChildScrollView(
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
                const SizedBox(height: 16),

                _buildSubscriptionCard(),
                const SizedBox(height: 16),
                _buildAdditionalDetails(),
                const SizedBox(height: 16),
                _buildDocuments(),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ============================================================
  // PROFILE HEADER (avatar + name + email)
  // ============================================================
  Widget _buildAdditionalDetails() => Container(
    decoration: _cardDecoration(),
    child: Column(
      children: [
        Obx(
          () => controller.isEditMode.value
              ? ListTile(
                  title: const Text('Purpose'),
                  subtitle: Text(
                    controller.purposeController.text.isEmpty
                        ? 'Select purpose'
                        : controller.purposeController.text,
                  ),
                  onTap: () async {
                    final result = await showModalBottomSheet<String>(
                      context: Get.context!,
                      builder: (_) => PurposePickerSheet(
                        selected: controller.purposeController.text,
                      ),
                    );
                    if (result != null) {
                      controller.purposeController.text = result;
                      controller.purpose.refresh();
                    }
                  },
                )
              : _infoRow(label: 'Purpose', value: controller.purpose.value),
        ),
        _divider(),
        _infoRow(label: 'Role', value: controller.role.value),
        _divider(),
        Obx(
          () => controller.isEditMode.value
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: StateDropdown(controller: controller.stateController),
                )
              : _infoRow(label: 'State', value: controller.state.value),
        ),
        _divider(),
        _infoRow(
          label: 'Subscription Start Date',
          value: controller.subscriptionStart.value,
        ),
        _divider(),
        _infoRow(
          label: 'Subscription End Date',
          value: controller.subscriptionEnd.value,
        ),
        Obx(
          () => controller.isEditMode.value
              ? Column(
                  children: [
                    _editField(
                      label: 'PAN Number',
                      controller: controller.panNumberController,
                    ),
                    _editField(
                      label: 'Address',
                      controller: controller.addressController,
                      maxLines: 3,
                    ),
                    _editField(
                      label: 'Company Name',
                      controller: controller.companyNameController,
                    ),
                    _editField(
                      label: 'GST Number',
                      controller: controller.gstNumberController,
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    ),
  );

  Widget _buildDocuments() => Container(
    decoration: _cardDecoration(),
    child: Column(
      children: [
        const ListTile(title: Text('Subscriber Documents')),
        Obx(
          () => Column(
            children: [
              ListTile(
                title: const Text('Data Agreement Form'),
                trailing: TextButton(
                  onPressed: controller.agreementUrl.value.isEmpty
                      ? null
                      : () => controller.openDocument(
                          controller.agreementUrl.value,
                        ),
                  child: const Text('Download Agreement'),
                ),
              ),
              for (final entry in const {
                'gst_document': 'GST Document',
                'pan_document': 'PAN Document',
                'signed_agreement': 'Signed Data Agreement',
              }.entries)
                ListTile(
                  title: Text(entry.value),
                  subtitle: Text(
                    controller.selectedDocuments[entry.key]?.name ?? '',
                  ),
                  trailing: controller.isEditMode.value
                      ? TextButton(
                          onPressed: () => controller.pickDocument(entry.key),
                          child: const Text('Upload'),
                        )
                      : TextButton(
                          onPressed:
                              (controller.documentUrls[entry.key] ?? '').isEmpty
                              ? null
                              : () => controller.openDocument(
                                  controller.documentUrls[entry.key]!,
                                ),
                          child: const Text('Download'),
                        ),
                ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildSubscriptionCard() {
    return Obx(() {
      final hasSubscription = controller.subscriptionTitle.value.isNotEmpty;

      return Container(
        width: double.infinity,
        decoration: _cardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
              child: Text(
                'Subscription Details',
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
              color: AppColors.borderCard,
            ),

            if (!hasSubscription)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No active subscription',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            else ...[
              // Plan
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primaryDark.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.workspace_premium_rounded,
                        color: AppColors.primaryDark,
                        size: 25,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.subscriptionTitle.value,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A2536),
                            ),
                          ),

                          if (controller.subscriptionSubtitle.value.isNotEmpty)
                            const SizedBox(height: 3),

                          if (controller.subscriptionSubtitle.value.isNotEmpty)
                            Text(
                              controller.subscriptionSubtitle.value,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              _divider(),

              _infoRow(
                label: 'Plan Type',
                value: controller.subscriptionPlanType.value.toUpperCase(),
              ),

              _divider(),

              // _infoRow(
              //   label: 'Price',
              //   value: '₹${controller.subscriptionPrice.value}',
              // ),
              //
              // _divider(),
              //
              // _infoRow(
              //   label: 'Base Amount',
              //   value:
              //   '₹${controller.subscriptionBaseAmount.value}',
              // ),
              //
              // _divider(),
              //
              // _infoRow(
              //   label: 'Variable Amount',
              //   value:
              //   '₹${controller.subscriptionVariableAmount.value}',
              // ),
              //
              // _divider(),
              //
              // _infoRow(
              //   label: 'Payment Mode',
              //   value: controller.subscriptionPaymentMode.value
              //       .toUpperCase(),
              // ),

              // if (controller.subscriptionFeatures.isNotEmpty) ...[
              //   _divider(),
              //
              //   const Padding(
              //     padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
              //     child: Text(
              //       'Features',
              //       style: TextStyle(
              //         fontSize: 13,
              //         fontWeight: FontWeight.w600,
              //         color: AppColors.textLight,
              //       ),
              //     ),
              //   ),
              //
              //   // ...controller.subscriptionFeatures.map(
              //   //       (feature) => Padding(
              //   //     padding: const EdgeInsets.fromLTRB(
              //   //       16,
              //   //       4,
              //   //       16,
              //   //       4,
              //   //     ),
              //   //     child: Row(
              //   //       crossAxisAlignment:
              //   //       CrossAxisAlignment.start,
              //   //       children: [
              //   //         const Icon(
              //   //           Icons.check_circle,
              //   //           size: 17,
              //   //           color: Colors.green,
              //   //         ),
              //   //         const SizedBox(width: 8),
              //   //         Expanded(
              //   //           child: Text(
              //   //             feature,
              //   //             style: const TextStyle(
              //   //               fontSize: 13,
              //   //               fontWeight: FontWeight.w500,
              //   //               color: Color(0xFF1A2536),
              //   //             ),
              //   //           ),
              //   //         ),
              //   //       ],
              //   //     ),
              //   //   ),
              //   // ),
              // ],

              // const SizedBox(height: 12),
            ],
          ],
        ),
      );
    });
  }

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
                color: AppColors.textSecondary,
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
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 6),

            // Role badge
            controller.role.value.isNotEmpty
                ? Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      controller.role.value.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                        letterSpacing: 0.5,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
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

          const Divider(height: 1, thickness: 0.5, color: AppColors.borderCard),

          // FULL NAME - EDITABLE
          Obx(
            () => controller.isEditMode.value
                ? _editField(
                    label: 'Full Name',
                    controller: controller.fullNameController,
                  )
                : _infoRow(
                    label: 'Full Name',
                    value: controller.fullName.value,
                  ),
          ),

          _divider(),

          // EMAIL - NOT EDITABLE
          _infoRow(label: 'Email', value: controller.email.value),

          _divider(),

          // CONTACT NUMBER - EDITABLE
          Obx(
            () => controller.isEditMode.value
                ? _editField(
                    label: 'Contact No.',
                    controller: controller.contactNoController,
                    keyboardType: TextInputType.phone,
                  )
                : _infoRow(
                    label: 'Contact No.',
                    value: controller.contactNo.value,
                  ),
          ),

          _divider(),

          // PAN - NOT EDITABLE
          _infoRow(label: 'PAN Number', value: controller.panNumber.value),

          _divider(),

          // ADDRESS - NOT EDITABLE
          _infoRow(label: 'Address', value: controller.address.value),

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

          const Divider(height: 1, thickness: 0.5, color: AppColors.borderCard),

          // COMPANY NAME - NOT EDITABLE
          _infoRow(label: 'Company Name', value: controller.companyName.value),

          _divider(),

          // GST NUMBER - NOT EDITABLE
          _infoRow(label: 'GST Number', value: controller.gstNumber.value),

          const SizedBox(height: 8),
        ],
      ),
    );
  }
  // ============================================================
  // EDIT FIELD (used in edit mode)
  // ============================================================

  Widget _editField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          SizedBox(
            width: 120,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textLight,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Text Field
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              maxLines: maxLines,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2536),
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.primaryDark,
                    width: 1.5,
                  ),
                ),
                filled: true,
                fillColor: AppColors.bgLightCool,
              ),
            ),
          ),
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
                color: AppColors.textLight,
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
      child: Divider(height: 1, thickness: 0.5, color: AppColors.separator),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.divider),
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
