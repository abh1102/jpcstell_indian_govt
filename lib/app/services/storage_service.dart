import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Centralised wrapper around [SharedPreferences] for persisting
/// user / session data locally on the device.
class StorageService {
  // ── Keys ───────────────────────────────────────────────────────
  static const _kTickets = 'saved_tickets';
  static const _kIsLoggedIn = 'is_logged_in';
  static const _kUserId = 'user_id';
  static const _kFullName = 'full_name';
  static const _kEmail = 'email';
  static const _kContactNo = 'contact_no';
  static const _kCompanyName = 'company_name';
  static const _kGstNumber = 'gst_number';
  static const _kPanNumber = 'pan_number';
  static const _kState = 'state';
  static const _kAddress = 'address';
  static const _kProfileImage = 'profile_image';
  static const _kToken = 'auth_token';

  late SharedPreferences _prefs;

  // ── Singleton ──────────────────────────────────────────────────
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  // ── Init (call once at app startup) ────────────────────────────
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── Save full user details from the login/register response ────
  Future<void> saveUserDetails(Map<String, dynamic> userData) async {
    await _prefs.setBool(_kIsLoggedIn, true);
    // Look for 'id' first, then 'user_id'
    final userId = _extractInt(userData, 'id') ?? _extractInt(userData, 'user_id') ?? 0;
    await _prefs.setInt(_kUserId, userId);
    await _prefs.setString(_kFullName, _extractString(userData, 'full_name'));
    await _prefs.setString(_kEmail, _extractString(userData, 'email'));
    await _prefs.setString(_kContactNo, _extractString(userData, 'contact_no'));
    await _prefs.setString(_kCompanyName, _extractString(userData, 'company_name'));
    await _prefs.setString(_kGstNumber, _extractString(userData, 'gst_number'));
    await _prefs.setString(_kPanNumber, _extractString(userData, 'pan_number'));
    await _prefs.setString(_kState, _extractString(userData, 'state'));
    await _prefs.setString(_kAddress, _extractString(userData, 'address'));
    await _prefs.setString(_kProfileImage, _extractString(userData, 'profile_image'));
  }

  /// Save the auth token separately (the login response may return it
  /// at the top level rather than inside the `user` object).
  Future<void> saveToken(String token) async {
    await _prefs.setString(_kToken, token);
  }

  /// Save user_id directly (for when it comes at the top level of login response).
  Future<void> setUserId(int id) async {
    await _prefs.setInt(_kUserId, id);
  }

  // ── Convenience: save from a flat map (e.g. register response) ─
  Future<void> saveFromRegister({
    required String fullName,
    required String email,
    required String contactNo,
    String companyName = '',
    String gstNumber = '',
    String panNumber = '',
    String state = '',
    String address = '',
  }) async {
    await _prefs.setBool(_kIsLoggedIn, true);
    await _prefs.setString(_kFullName, fullName);
    await _prefs.setString(_kEmail, email);
    await _prefs.setString(_kContactNo, contactNo);
    await _prefs.setString(_kCompanyName, companyName);
    await _prefs.setString(_kGstNumber, gstNumber);
    await _prefs.setString(_kPanNumber, panNumber);
    await _prefs.setString(_kState, state);
    await _prefs.setString(_kAddress, address);
  }

  // ── Getters ────────────────────────────────────────────────────
  bool get isLoggedIn => _prefs.getBool(_kIsLoggedIn) ?? false;
  int get userId => _prefs.getInt(_kUserId) ?? 0;
  String get fullName => _prefs.getString(_kFullName) ?? '';
  String get email => _prefs.getString(_kEmail) ?? '';
  String get contactNo => _prefs.getString(_kContactNo) ?? '';
  String get companyName => _prefs.getString(_kCompanyName) ?? '';
  String get gstNumber => _prefs.getString(_kGstNumber) ?? '';
  String get panNumber => _prefs.getString(_kPanNumber) ?? '';
  String get state => _prefs.getString(_kState) ?? '';
  String get address => _prefs.getString(_kAddress) ?? '';
  String get profileImage => _prefs.getString(_kProfileImage) ?? '';
  String get token => _prefs.getString(_kToken) ?? '';

  /// Returns a display name: full name if available, else email prefix.
  String get displayName {
    if (fullName.isNotEmpty) return fullName;
    if (email.isNotEmpty) return email.split('@').first;
    return 'User';
  }

  // ── Tickets (local storage) ────────────────────────────────────
  Future<void> saveTickets(List<Map<String, dynamic>> tickets) async {
    final encoded = jsonEncode(tickets);
    await _prefs.setString(_kTickets, encoded);
  }

  List<Map<String, dynamic>> loadTickets() {
    final encoded = _prefs.getString(_kTickets);
    if (encoded == null || encoded.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(encoded);
    return decoded.cast<Map<String, dynamic>>();
  }

  // ── Clear (logout) ─────────────────────────────────────────────
  Future<void> clearAll() async {
    await _prefs.clear();
  }

  // ── Helpers ────────────────────────────────────────────────────
  String _extractString(Map<String, dynamic> map, String key) {
    final value = map[key];
    return value?.toString() ?? '';
  }

  int? _extractInt(Map<String, dynamic> map, String key) {
    final value = map[key];
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
