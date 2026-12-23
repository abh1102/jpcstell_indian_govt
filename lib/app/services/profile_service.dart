import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';

import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class ProfileService {
  final Dio _dio = ApiClient().dio;

  /// GET api/profile/{userId}/
  ///
  /// Returns profile data wrapped in a "data" key.
  Future<Map<String, dynamic>> getProfile({required int userId}) async {
    try {
      final endpoint = ApiEndpoints.getProfile(userId);
      print('Get Profile URL: ${ApiConfig.baseUrl}$endpoint');

      final response = await _dio.get(
        '${ApiConfig.baseUrl}$endpoint',
        options: Options(headers: {'Accept': 'application/json'}),
      );

      print('Get Profile Response Status: ${response.statusCode}');
      log('Get Profile Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        // API wraps result in { success, message, data: { ... } }
        if (data.containsKey('data') && data['data'] is Map<String, dynamic>) {
          return data['data'] as Map<String, dynamic>;
        }
        return data;
      }

      return {};
    } on DioException catch (e) {
      print('========== GET PROFILE DIO ERROR ==========');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Status Code: ${e.response?.statusCode}');
      log('Response Data: ${e.response?.data}');
      print('============================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== GET PROFILE UNKNOWN ERROR ==========');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('=================================================');

      rethrow;
    }
  }

  /// PUT api/profile/update/
  ///
  /// Body: user_id, full_name, email, contact_no, purpose, address,
  ///       gst_number, pan_number, company_name, state, password,
  ///       gst_document, pan_document, signed_agreement
  Future<Map<String, dynamic>> updateProfile({
    required int userId,
    String? fullName,
    String? email,
    String? contactNo,
    String? purpose,
    String? address,
    String? gstNumber,
    String? panNumber,
    String? companyName,
    String? state,
    String? password,
    String? gstDocument,
    String? panDocument,
    String? signedAgreement,
    Map<String, PlatformFile> documents = const {},
  }) async {
    try {
      print(
        'Update Profile URL: ${ApiConfig.baseUrl}${ApiEndpoints.updateProfile}',
      );
      print('User ID: $userId');

      await _ensureCsrfCookie();

      // Build request body
      final body = <String, dynamic>{'user_id': userId};

      if (fullName != null) body['full_name'] = fullName;
      if (email != null) body['email'] = email;
      if (contactNo != null) body['contact_no'] = contactNo;
      if (purpose != null) body['purpose'] = purpose;
      if (address != null) body['address'] = address;
      if (gstNumber != null) body['gst_number'] = gstNumber;
      if (panNumber != null) body['pan_number'] = panNumber;
      if (companyName != null) body['company_name'] = companyName;
      if (state != null) body['state'] = state;
      if (password != null) body['password'] = password;
      if (gstDocument != null) body['gst_document'] = gstDocument;
      if (panDocument != null) body['pan_document'] = panDocument;
      if (signedAgreement != null) body['signed_agreement'] = signedAgreement;

      final response = await _dio.patch(
        '${ApiConfig.baseUrl}${ApiEndpoints.updateProfile}',
        data: documents.isEmpty
            ? body
            : FormData.fromMap({
                for (final entry in body.entries)
                  entry.key: entry.value.toString(),
                for (final entry in documents.entries)
                  entry.key: MultipartFile.fromBytes(
                    await entry.value.xFile.readAsBytes(),
                    filename: entry.value.name,
                  ),
              }),
        options: Options(
          headers: {
            if (documents.isEmpty) 'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      print('Update Profile Response Status: ${response.statusCode}');
      print('Update Profile Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return data;
      }

      return {'success': true, 'message': 'Profile updated successfully'};
    } on DioException catch (e) {
      print('========== UPDATE PROFILE DIO ERROR ==========');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Status Code: ${e.response?.statusCode}');
      print('Response Data: ${e.response?.data}');
      print('===============================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== UPDATE PROFILE UNKNOWN ERROR ==========');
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
