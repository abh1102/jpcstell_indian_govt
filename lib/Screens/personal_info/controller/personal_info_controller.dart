import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';

class PersonalInfoController extends GetxController {
  // ── Services ─────────────────────────────────────────────────
  final StorageService _storageService = StorageService();

  // ── Reactive user data ───────────────────────────────────────
  final fullName = ''.obs;
  final email = ''.obs;
  final contactNo = ''.obs;
  final companyName = ''.obs;
  final gstNumber = ''.obs;
  final panNumber = ''.obs;
  final state = ''.obs;
  final address = ''.obs;
  final profileImage = ''.obs;

  // ── Init ─────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  void _loadProfile() {
    fullName.value = _storageService.fullName;
    email.value = _storageService.email;
    contactNo.value = _storageService.contactNo;
    companyName.value = _storageService.companyName;
    gstNumber.value = _storageService.gstNumber;
    panNumber.value = _storageService.panNumber;
    state.value = _storageService.state;
    address.value = _storageService.address;
    profileImage.value = _storageService.profileImage;
  }
}
