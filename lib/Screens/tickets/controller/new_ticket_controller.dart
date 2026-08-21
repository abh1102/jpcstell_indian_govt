import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../app/services/ticket_service.dart';
import '../../support/controller/support_controller.dart';
import '../../support/model/ticket_model.dart';

class NewTicketController extends GetxController {
  // ----------------------------------------------------------
  // SERVICES
  // ----------------------------------------------------------

  final TicketService _ticketService = TicketService();
  final StorageService _storageService = StorageService();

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

      // Call API (best-effort – we save locally either way)
      await _ticketService.createTicket(
        category: selectedCategory.value,
        subject: subjectController.text.trim(),
        priority: selectedPriority.value,
        description: descriptionController.text.trim(),
      );

      // Save locally regardless of API result so the user sees it
      final ticket = _saveTicketLocally(
        subject: subjectController.text.trim(),
        category: selectedCategory.value,
        priority: selectedPriority.value,
        description: descriptionController.text.trim(),
      );

      // Directly update SupportController so the list refreshes
      _updateSupportController(ticket);

      Get.back();

      Get.snackbar(
        'Ticket Created',
        'Your support ticket has been created successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF18A957),
        colorText: Colors.white,
      );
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
  // SAVE TICKET LOCALLY
  // ----------------------------------------------------------

  void _updateSupportController(TicketModel ticket) {
    try {
      final supportController = Get.find<SupportController>();
      supportController.tickets.insert(0, ticket);
      supportController.openCount.value =
          (int.parse(supportController.openCount.value) + 1).toString();
    } catch (_) {
      // SupportController not registered yet – will load from storage on init
    }
  }

  TicketModel _saveTicketLocally({
    required String subject,
    required String category,
    required String priority,
    required String description,
  }) {
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')} '
        '${_monthName(now.month)} '
        '${now.year}';
    final ticketId = '#JPC${now.year}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}'
        '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';

    final ticket = TicketModel(
      ticketId: ticketId,
      title: subject,
      date: dateStr,
      status: 'Open',
      category: category,
      priority: priority,
      description: description,
    );

    final existing = _storageService.loadTickets();
    existing.add(ticket.toJson());
    _storageService.saveTickets(existing);

    return ticket;
  }

  String _monthName(int month) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return months[month];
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
