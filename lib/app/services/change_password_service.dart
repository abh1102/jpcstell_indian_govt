import 'package:dio/dio.dart';

import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class ChangePasswordService {
  final Dio _dio = ApiClient().dio;

  /// POST api/change-password/
  ///
  /// Body: user_id, email, password
  Future<Map<String, dynamic>> changePassword({
    required int userId,
    required String email,
    required String password,
  }) async {
    try {
      print('Change Password URL: ${ApiConfig.baseUrl}${ApiEndpoints.forgotPassword}');
      print('User ID: $userId');
      print('Email: $email');

      await _ensureCsrfCookie();

      final formData = FormData.fromMap({
        'user_id': userId,
        'email': email,
        'password': password,
      });

      final response = await _dio.post(
        '${ApiConfig.baseUrl}${ApiEndpoints.forgotPassword}',
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
            'Accept': 'application/json',
          },
        ),
      );

      print('Change Password Response Status: ${response.statusCode}');
      print('Change Password Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return data;
      }

      return {'success': true, 'message': 'Password changed successfully'};
    } on DioException catch (e) {
      print('========== CHANGE PASSWORD DIO ERROR ==========');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Status Code: ${e.response?.statusCode}');
      print('Response Data: ${e.response?.data}');
      print('===============================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== CHANGE PASSWORD UNKNOWN ERROR ==========');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('=================================================');

      rethrow;
    }
  }

  Future<void> _ensureCsrfCookie() async {
    try {
      final uri = Uri.parse(ApiConfig.baseUrl);
      final existing = await ApiClient.cookieJar.loadForRequest(uri);
      final hasCsrf = existing.any((cookie) => cookie.name == 'csrftoken');

      if (hasCsrf) {
        print('✅ CSRF cookie already present');
        return;
      }

      print('Fetching CSRF cookie from ${ApiConfig.baseUrl}');
      await _dio.get(ApiConfig.baseUrl);
      print('✅ CSRF cookie fetch complete');
    } catch (e, stackTrace) {
      print('⚠️ COULD NOT OBTAIN CSRF COOKIE');
      print('Error: $e');
      print('StackTrace: $stackTrace');
    }
  }
}
