import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../model/report_model.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';
import 'storage_service.dart';

class ReportApiException implements Exception {
  final String message;
  const ReportApiException(this.message);

  @override
  String toString() => message;
}

class ReportService {
  final Dio _dio;

  ReportService({Dio? dio}) : _dio = dio ?? ApiClient().dio;

  Future<List<ReportModel>> getAllReports() async {
    final userId = StorageService().userId;
    if (userId <= 0) {
      throw const ReportApiException('Please sign in to view reports.');
    }
    return fetchReportsForUser(userId);
  }

  /// The server determines the reports available to this user.
  Future<List<ReportModel>> fetchReportsForUser(int userId) async {
    try {
      final response = await _dio.post(
        '${ApiConfig.baseUrl}${ApiEndpoints.allReports}',
        data: {'user_id': userId},
        options: Options(headers: {'Accept': 'application/json'}),
      );
      final data = response.data;
      if (data is Map) {
        if (data['status'] == false || data['success'] == false) {
          throw const ReportApiException(
            'Reports could not be loaded. Please try again.',
          );
        }
        final list = data['data'] ?? data['reports'];
        if (list is List) return _parseReports(list);
      } else if (data is List) {
        return _parseReports(data);
      }
      throw const ReportApiException(
        'The report server returned an unexpected response.',
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint(
          'Report request failed: HTTP ${e.response?.statusCode ?? 'unavailable'}',
        );
      }
      throw const ReportApiException(
        'The report server is unavailable. Please try again.',
      );
    }
  }

  List<ReportModel> _parseReports(List<dynamic> list) => list
      .whereType<Map>()
      .map((item) => ReportModel.fromJson(Map<String, dynamic>.from(item)))
      .toList();
}
