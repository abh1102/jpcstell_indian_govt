import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';
import '../../Screens/notification/model/notification_model.dart';

class NotificationService {
  final Dio _dio = ApiClient().dio;

  /// Fetches all notifications from the API.
  ///
  /// Returns a list of [NotificationModel] on success, empty list on failure.
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.notifications}';

      if (kDebugMode) {
        print('========== GET NOTIFICATIONS ==========');
        print('URL: $url');
      }

      final response = await _dio.get(
        url,
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      if (kDebugMode) {
        print('Get Notifications Status: ${response.statusCode}');
        print('Get Notifications Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic> && data['success'] == true) {
        final List<dynamic> notificationList = data['data'] ?? [];
        return notificationList
            .map((json) => NotificationModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== GET NOTIFICATIONS DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('==================================================');
      }
      return [];
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== GET NOTIFICATIONS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('======================================================');
      }
      return [];
    }
  }

  /// Marks a single notification as read via PATCH.
  ///
  /// Returns `true` on success, `false` on failure.
  Future<bool> markNotificationAsRead({required int notificationId}) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.notifications}';

      if (kDebugMode) {
        print('========== MARK NOTIFICATION AS READ ==========');
        print('URL: $url');
        print('notification_id: $notificationId');
      }

      final response = await _dio.patch(
        url,
        data: {
          'notification_id': notificationId,
          'is_read': true,
        },
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (kDebugMode) {
        print('Mark As Read Status: ${response.statusCode}');
        print('Mark As Read Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return data['success'] as bool? ?? false;
      }

      return false;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== MARK NOTIFICATION AS READ DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('=========================================================');
      }
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== MARK NOTIFICATION AS READ UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('===========================================================');
      }
      return false;
    }
  }
}
