import 'package:dio/dio.dart';

import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class ForgotPasswordService {
  final Dio _dio = ApiClient().dio;

  /// POST api/auth/forgot-password/ with empty body (triggers reset email/OTP).
  Future<Map<String, dynamic>> sendResetRequest() async {
    try {
      print('Forgot Password URL: ${ApiConfig.baseUrl}${ApiEndpoints.forgotPassword}');

      await _ensureCsrfCookie();

      final response = await _dio.post(
        '${ApiConfig.baseUrl}${ApiEndpoints.forgotPassword}',
        data: {},
        options: Options(
          headers: {
            'Accept': '*/*',
          },
        ),
      );

      print('Forgot Password Response Status: ${response.statusCode}');
      print('Forgot Password Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return data;
      }

      return {'success': true, 'message': 'Request processed'};
    } on DioException catch (e) {
      print('========== FORGOT PASSWORD DIO ERROR ==========');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Status Code: ${e.response?.statusCode}');
      print('Response Data: ${e.response?.data}');
      print('===============================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== FORGOT PASSWORD UNKNOWN ERROR ==========');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('===================================================');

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
