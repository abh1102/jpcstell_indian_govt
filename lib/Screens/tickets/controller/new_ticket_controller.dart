import 'package:flutter/material.dart';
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
    'Report Issue',
    'Payment Issue',
    'Subscription',
    'Technical Issue',
    'Account Issue',
    'Other',
  ];

  // ----------------------------------------------------------
  // LOADING STATE
  // ----------------------------------------------------------

  final isSubmitting = false.obs;

  // ----------------------------------------------------------
  // SELECTION CHANGES
  // ----------------------------------------------------------

  void selectCategory(String value) {
    selectedCategory.value = value;
  }

  void selectPriority(String value) {
    selectedPriority.value = value;
  }

  // ----------------------------------------------------------
  // SUBMIT
  // ----------------------------------------------------------

  Future<void> createTicket() async {
    if (selectedCategory.value == 'Select Category') {
      Get.snackbar(
        'Category Required',
        'Please select a category.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (subjectController.text.trim().isEmpty) {
      Get.snackbar(
        'Subject Required',
        'Please enter a subject.',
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

      // Call API to create ticket
      final success = await _ticketService.createTicket(
        category: selectedCategory.value,
        subject: subjectController.text.trim(),
        priority: selectedPriority.value,
        description: descriptionController.text.trim(),
      );

      // Refresh the tickets list from API
      try {
        final supportController = Get.find<SupportController>();
        await supportController.loadTickets();
      } catch (_) {
        // SupportController not registered yet
      }

      Get.back();

      if (success) {
        Get.snackbar(
          'Ticket Created',
          'Your support ticket has been created successfully.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF18A957),
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Ticket Created',
          'Your ticket was submitted. It may take a moment to appear.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF18A957),
          colorText: Colors.white,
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
    subjectController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
