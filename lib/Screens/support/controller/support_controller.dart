import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../model/ticket_model.dart';

class SupportController extends GetxController {
  // ----------------------------------------------------------
  // SERVICE
  // ----------------------------------------------------------

  final StorageService _storageService = StorageService();

  // ----------------------------------------------------------
  // LOADING STATE
  // ----------------------------------------------------------

  final isLoading = false.obs;

  // ----------------------------------------------------------
  // STATUS SUMMARY
  // ----------------------------------------------------------

  final openCount = '0'.obs;
  final inProgressCount = '0'.obs;
  final resolvedCount = '0'.obs;

  // ----------------------------------------------------------
  // TICKETS
  // ----------------------------------------------------------

  final tickets = <TicketModel>[].obs;

  // ----------------------------------------------------------
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();
    loadTickets();
  }

  // ----------------------------------------------------------
  // LOAD TICKETS FROM LOCAL STORAGE
  // ----------------------------------------------------------

  Future<void> loadTickets() async {
    try {
      isLoading.value = true;

      final raw = _storageService.loadTickets();
      tickets.value = raw
          .map((json) => TicketModel.fromJson(json))
          .toList();

      // Sort newest first (by ticketId which contains date)
      tickets.sort((a, b) => b.ticketId.compareTo(a.ticketId));

      _updateCounts();
    } catch (e) {
      tickets.value = [];
      _updateCounts();
    } finally {
      isLoading.value = false;
    }
  }

  void _updateCounts() {
    int open = 0;
    int inProgress = 0;
    int resolved = 0;

    for (final t in tickets) {
      switch (t.status.toLowerCase()) {
        case 'open':
          open++;
          break;
        case 'in progress':
          inProgress++;
          break;
        case 'resolved':
          resolved++;
          break;
      }
    }

    openCount.value = open.toString();
    inProgressCount.value = inProgress.toString();
    resolvedCount.value = resolved.toString();
  }

  // ----------------------------------------------------------
  // TICKET TAP
  // ----------------------------------------------------------

  void onTicketTap(TicketModel ticket) {
    // TODO: Open ticket details screen here.
  }

  // ----------------------------------------------------------
  // NAVIGATION
  // ----------------------------------------------------------

  void openNewTicket() {
    Get.toNamed(AppRoutes.newTicket);
  }

  void openAiAssistant() {
    Get.toNamed(AppRoutes.aiAssistant);
  }
}
