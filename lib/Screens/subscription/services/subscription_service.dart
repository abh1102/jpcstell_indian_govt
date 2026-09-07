import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../app/config/api_config.dart';
import '../../../app/config/network/api_client.dart';

import '../../../app/config/network/api_endpoints.dart';
import '../model/subscription_plan.dart';

class SubscriptionService {
  final Dio _dio = ApiClient().dio;

  /// Fetch subscription plans by type.
  /// [type] can be 'yearly', 'standalone', or 'archive'.
  Future<List<SubscriptionPlan>> getSubscriptionPlans({
    String? type,
  }) async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.subscriptionPlans}';

      if (kDebugMode) {
        print('Subscription Plans URL: $url');
        print('Subscription Plans Type: $type');
      }

      final queryParams = <String, dynamic>{};
      if (type != null && type.isNotEmpty) {
        queryParams['type'] = type;
      }

      final response = await _dio.get(
        url,
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      if (kDebugMode) {
        print('Subscription Plans Response Status: ${response.statusCode}');
        print('Subscription Plans Response Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic>) {
        final success = data['success'] as bool? ?? false;

        if (success && data['data'] is List) {
          final plansList = data['data'] as List<dynamic>;
          return plansList
              .map((item) =>
                  SubscriptionPlan.fromJson(item as Map<String, dynamic>))
              .toList();
        }
      }

      if (kDebugMode) {
        print('Subscription Plans: Unexpected response format');
        print('Subscription Plans Response Type: ${data.runtimeType}');
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== SUBSCRIPTION PLANS DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('URL: ${e.requestOptions.uri}');
        print('Method: ${e.requestOptions.method}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('==================================================');
      }
      return [];
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== SUBSCRIPTION PLANS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('=======================================================');
      }
      return [];
    }
  }

  /// Fetch only active non-archived plans (for the Plans tab).
  Future<List<SubscriptionPlan>> getActivePlans() async {
    final allPlans = await getSubscriptionPlans();
    return allPlans
        .where((plan) => plan.isActive && !plan.isArchived)
        .toList();
  }

  /// Fetch standalone plans (type=standalone).
  Future<List<SubscriptionPlan>> getStandalonePlans() async {
    final allPlans = await getSubscriptionPlans(type: 'standalone');
    return allPlans
        .where((plan) => plan.isActive && !plan.isArchived)
        .toList();
  }

  /// Fetch archived plans (type=archive).
  Future<List<SubscriptionPlan>> getArchivedPlans() async {
    final allPlans = await getSubscriptionPlans(type: 'archive');
    return allPlans;
  }
}
