import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewTicketController extends GetxController {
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

  void createTicket() {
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

    // TODO: API call

    Get.back();

    Get.snackbar(
      'Ticket Created',
      'Your support ticket has been created successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF18A957),
      colorText: Colors.white,
    );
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
