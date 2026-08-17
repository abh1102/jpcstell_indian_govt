
import 'package:shared_preferences/shared_preferences.dart';

class OtpStorage {
  static const String _otpKey = 'saved_otp';
  static const String _emailKey = 'saved_otp_email';

  static Future<void> saveOtp({
    required String email,
    required int otp,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
    await prefs.setInt(_otpKey, otp);
  }

  static Future<int?> getOtp() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_otpKey);
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_otpKey);
    await prefs.remove(_emailKey);
  }
}
