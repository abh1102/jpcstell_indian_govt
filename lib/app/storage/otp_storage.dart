import 'package:shared_preferences/shared_preferences.dart';

class OtpStorage {
  static const String _otpKey = 'saved_otp';
  static const String _emailKey = 'saved_otp_email';
  static const String _userIdKey = 'saved_otp_user_id';

  static Future<void> saveOtp({
    required String email,
    required int otp,
    int? userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
    await prefs.setInt(_otpKey, otp);
    if (userId != null) {
      await prefs.setInt(_userIdKey, userId);
    }
  }

  static Future<int?> getOtp() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_otpKey);
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userIdKey);
  }

  /// Clears OTP and email but preserves userId for the reset password step.
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_otpKey);
    await prefs.remove(_emailKey);
    // Note: _userIdKey is intentionally NOT cleared here so it is
    // available in the reset-password step.
  }

  /// Fully clears all OTP-related data including userId.
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_otpKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_userIdKey);
  }
}
