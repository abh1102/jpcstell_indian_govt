import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

import '../../model/register_response.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class RegisterService {
  final Dio _dio = ApiClient().dio;

  Future<RegisterResponse> register({
    required String fullName,
    required String email,
    required String contactNo,
    required String password,
    String purpose = '',
    String gstNumber = '',
    String address = '',
    String panNumber = '',
    String state = '',
    String companyName = '',
    PlatformFile? gstDocument,
  }) async {
    try {
      final formData = FormData.fromMap({
        'full_name': fullName,
        'email': email,
        'contact_no': contactNo,
        'password': password,
        'purpose': purpose,
        'gst_number': gstNumber,
        'address': address,
        'pan_number': panNumber,
        'state': state,
        'company_name': companyName,
        if (gstDocument != null)
          'gst_document': await _multipartFile(gstDocument),
      });

      print('Register URL: ${ApiConfig.baseUrl}${ApiEndpoints.register}');
      print('Register Data: ${formData.fields}');
      print('Register Files: ${formData.files}');

      // Django only accepts a state-changing request when a csrftoken cookie
      // has been issued by the server first.
      await _ensureCsrfCookie();

      final response = await _dio.post(
        '${ApiConfig.baseUrl}${ApiEndpoints.register}',
        data: formData,
      );

      print('Register Response Status: ${response.statusCode}');
      print('Register Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return RegisterResponse.fromJson(data);
      }

      print('Register Error: Unexpected response format');
      print('Register Response Type: ${data.runtimeType}');

      throw Exception('Unexpected response format');
    } on DioException catch (e) {
      print('========== REGISTER DIO ERROR ==========');
      print('Register Error Type: ${e.type}');
      print('Register Error Message: ${e.message}');
      print('Register URL: ${e.requestOptions.uri}');
      print('Register Method: ${e.requestOptions.method}');
      print('Register Status Code: ${e.response?.statusCode}');
      print('Register Response Data: ${e.response?.data}');
      print('Register Response Headers: ${e.response?.headers}');
      print('========================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== REGISTER UNKNOWN ERROR ==========');
      print('Register Error: $e');
      print('Register StackTrace: $stackTrace');
      print('============================================');

      rethrow;
    }
  }

  /// Django's CSRF middleware requires a `csrftoken` cookie before accepting
  /// a POST. Best effort: fetch the base URL once so any csrftoken cookie
  /// issued by the server is stored in the shared cookie jar. The Register
  /// request itself always carries the Referer + X-CSRFToken headers via
  /// [CsrfInterceptor].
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

  Future<MultipartFile> _multipartFile(PlatformFile file) async {
    final filename = file.name.isEmpty ? 'gst_document' : file.name;

    final localPath = file.path;

    // On native platforms the file is available via its local path.
    // On web, [path] is not a real filesystem path, so skip it.
    if (localPath != null && !kIsWeb) {
      return MultipartFile.fromFile(localPath, filename: filename);
    }

    // On web the file contents are loaded into memory (withData: true).
    final bytes = file.bytes;

    if (bytes != null) {
      return MultipartFile.fromBytes(bytes, filename: filename);
    }

    return MultipartFile.fromBytes(
      await file.xFile.readAsBytes(),
      filename: filename,
    );
  }
}
