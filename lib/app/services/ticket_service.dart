import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';
import '../../Screens/support/model/ticket_model.dart';
import 'storage_service.dart';

class TicketService {
  final Dio _dio = ApiClient().dio;

  /// Fetches all support tickets for the given user from the API.
  Future<List<TicketModel>> getTickets() async {
    try {
      final userId = StorageService().userId;
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.getTickets(userId)}';

      if (kDebugMode) {
        print('========== GET TICKETS ==========');
        print('URL: $url');
        print('User ID: $userId');
        print('Is Logged In: ${StorageService().isLoggedIn}');
        print('Token: ${StorageService().token}');
      }

      if (userId == 0) {
        if (kDebugMode) {
          print(
            '⚠️ User ID is 0 – cannot fetch tickets. Check login response.',
          );
        }
        return [];
      }

      final response = await _dio.get(
        url,
        options: Options(headers: {'Accept': 'application/json'}),
      );

      if (kDebugMode) {
        print('Get Tickets Status: ${response.statusCode}');
        print('Get Tickets Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic> && data['success'] == true) {
        final List<dynamic> ticketList = data['data'] ?? [];
        return ticketList
            .map((json) => TicketModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== GET TICKETS DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('============================================');
      }
      return [];
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== GET TICKETS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('=================================================');
      }
      return [];
    }
  }

  /// Creates a new support ticket.
  ///
  /// Returns `true` on success, `false` on failure.
  Future<bool> createTicket({
    required String category,
    required String subject,
    required String priority,
    required String description,
    PlatformFile? attachment,
  }) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.createTicket}';
      final userId = StorageService().userId;

      if (kDebugMode) {
        print('Create Ticket URL: $url');
        print('Create Ticket user_id: $userId');
      }

      final formData = FormData.fromMap({
        'user_id': userId,
        'category': category,
        'subject': subject,
        'priority': priority,
        'description': description,
        if (attachment != null)
          'attachment': MultipartFile.fromBytes(
            await attachment.xFile.readAsBytes(),
            filename: attachment.name,
          ),
      });

      final response = await _dio.post(
        url,
        data: formData,
        options: Options(headers: {'Accept': 'application/json'}),
      );

      if (kDebugMode) {
        print('Create Ticket Response Status: ${response.statusCode}');
        print('Create Ticket Response Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic>) {
        final success = data['success'] as bool? ?? false;
        return success;
      }

      return false;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== CREATE TICKET DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('URL: ${e.requestOptions.uri}');
        print('Method: ${e.requestOptions.method}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('==============================================');
      }
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== CREATE TICKET UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('==================================================');
      }
      return false;
    }
  }
}
