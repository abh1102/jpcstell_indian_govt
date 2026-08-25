import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';

import '../../model/login_response.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class LoginService {
  final Dio _dio = ApiClient().dio;

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      print('Login URL: ${ApiConfig.baseUrl}${ApiEndpoints.login}');
      print('Login Email: $email');

      await _ensureCsrfCookie();

      final csrfToken = await _getCsrfToken();

      final formData = FormData.fromMap({
        'email': email,
        'password': password,
      });

      final response = await _dio.post(
        '${ApiConfig.baseUrl}${ApiEndpoints.login}',
        data: formData,
        options: Options(
          headers: {
            'Accept': '*/*',
            'X-CSRFTOKEN': csrfToken,
          },
        ),
      );

      print('Login Response Status: ${response.statusCode}');
      print('Login Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return LoginResponse.fromJson(data);
      }

      print('Login Error: Unexpected response format');
      print('Login Response Type: ${data.runtimeType}');

      throw Exception('Unexpected response format');
    } on DioException catch (e) {
      print('========== LOGIN DIO ERROR ==========');
      print('Login Error Type: ${e.type}');
      print('Login Error Message: ${e.message}');
      print('Login URL: ${e.requestOptions.uri}');
      print('Login Method: ${e.requestOptions.method}');
      print('Login Status Code: ${e.response?.statusCode}');
      print('Login Response Data: ${e.response?.data}');
      print('Login Response Headers: ${e.response?.headers}');
      print('=====================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== LOGIN UNKNOWN ERROR ==========');
      print('Login Error: $e');
      print('Login StackTrace: $stackTrace');
      print('=========================================');

      rethrow;
    }
  }

  Future<String> _getCsrfToken() async {
    try {
      final uri = Uri.parse(ApiConfig.baseUrl);
      final cookies = await ApiClient.cookieJar.loadForRequest(uri);
      final csrfCookie = cookies.firstWhere(
        (cookie) => cookie.name == 'csrftoken',
        orElse: () => Cookie('csrftoken', ''),
      );
      return csrfCookie.value;
    } catch (e) {
      print('⚠️ Could not read CSRF token: $e');
      return '';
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
