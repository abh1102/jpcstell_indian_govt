import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../model/report_model.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';
import 'storage_service.dart';

class ReportService {
  final Dio _dio = ApiClient().dio;

  /// Fetch all reports for the logged-in user.
  Future<List<ReportModel>> getAllReports() async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.allReports}';
      final userId = StorageService().userId;

      if (kDebugMode) {
        print('All Reports URL: $url');
        print('All Reports user_id: $userId');
      }

      final response = await _dio.post(
        url,
        data: {
          'user_id': userId,
        },
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      if (kDebugMode) {
        print('All Reports Response Status: ${response.statusCode}');
       log('All Reports Response Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic>) {
        final status = data['status'] as bool? ?? false;

        if (status && data['data'] is List) {
          final list = data['data'] as List<dynamic>;

          return list
              .map(
                (item) => ReportModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
              .toList();
        }
      }

      if (data is List) {
        return data
            .map(
              (item) => ReportModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
            .toList();
      }

      if (kDebugMode) {
        print('All Reports: Unexpected response format');
        print('All Reports Response Type: ${data.runtimeType}');
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== ALL REPORTS DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('URL: ${e.requestOptions.uri}');
        print('Method: ${e.requestOptions.method}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('============================================');
      }

      return [];
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== ALL REPORTS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('=================================================');
      }

      return [];
    }
  }}
