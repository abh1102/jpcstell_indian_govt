import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

import '../../../app/services/ticket_service.dart';
import '../../support/controller/support_controller.dart';

class NewTicketController extends GetxController {
  // ----------------------------------------------------------
  // SERVICES
  // ----------------------------------------------------------

  final TicketService _ticketService = TicketService();

  // ----------------------------------------------------------
  // FORM CONTROLLERS
  // ----------------------------------------------------------

  final subjectController = TextEditingController();
  final descriptionController = TextEditingController();

  // ----------------------------------------------------------
  // SELECTIONS
  // ----------------------------------------------------------

  final selectedCategory = 'Select Category'.obs;
  final selectedPriority = 'Medium'.obs;

  final categories = [
    'Select Category',
    'Account & Access',
    'Subscription & Billing',
    'Technical Issue',
    'Data & Content',
    'Feedback',
    'Other',
  ];
  final attachment = Rxn<PlatformFile>();
  Future<void> pickAttachment() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg'],
      withData: true,
    );
    if (result == null) return;
    if (result.files.single.size > 15 * 1024 * 1024) {
      Get.snackbar('Attachment', 'Maximum file size is 15 MB.');
      return;
    }
    attachment.value = result.files.single;
  }

  final isSubmitting = false.obs;

  void selectCategory(String value) {
    selectedCategory.value = value;
  }

  void selectPriority(String value) {
    selectedPriority.value = value;
  }

  Future<void> createTicket() async {
    if (selectedCategory.value == 'Select Category') {
      Get.snackbar(
        'Category Required',
        'Please select a category.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      Get.snackbar(
        'Description Required',
        'Please describe your issue.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (isSubmitting.value) return;

    try {
      isSubmitting.value = true;

      // Call API to create the ticket
      final success = await _ticketService.createTicket(
        category: selectedCategory.value,
        subject: selectedCategory.value,
        attachment: attachment.value,
        priority: selectedPriority.value,
        description: descriptionController.text.trim(),
      );

      if (success) {
        // Reload tickets from API so the list reflects the new ticket
        try {
          final supportController = Get.find<SupportController>();
          await supportController.loadTickets();
        } catch (_) {
          // SupportController not registered yet – will load on init
        }

        Get.back();

        Get.snackbar(
          'Ticket Created',
          'Your support ticket has been created successfully.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF18A957),
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Failed',
          'Could not create ticket. Please try again.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // ----------------------------------------------------------
  // CLEANUP
  // ----------------------------------------------------------

  @override
  void onClose() {
    // Note: Do NOT dispose TextEditingControllers here.
    // Getx lifecycle can call onClose before the widget tree is fully
    // torn down, causing 'TextEditingController used after dispose' errors.
    super.onClose();
  }
}
