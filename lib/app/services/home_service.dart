import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../Screens/home/model/key_indicator.dart';
import '../../Screens/home/model/latest_news.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class HomeService {
  final Dio _dio = ApiClient().dio;

  /// Fetch key indicators from the API
  Future<List<KeyIndicator>> getKeyIndicators() async {
    try {
      final url = '${ApiConfig.baseUrl}${ApiEndpoints.keyIndicators}';

      if (kDebugMode) {
        print('Key Indicators URL: $url');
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
        print('Key Indicators Response Status: ${response.statusCode}');
        print('Key Indicators Response Data: ${response.data}');
      }

      final data = response.data;

      if (data is Map<String, dynamic>) {
        final success = data['success'] as bool? ?? false;

        if (success && data['data'] is Map<String, dynamic>) {
          final dataObj = data['data'] as Map<String, dynamic>;
          final insights = dataObj['insights'] as List<dynamic>? ?? [];

          return insights
              .map((item) => KeyIndicator.fromJson(item as Map<String, dynamic>))
              .toList();
        }
      }

      if (kDebugMode) {
        print('Key Indicators: Unexpected response format');
        print('Key Indicators Response Type: ${data.runtimeType}');
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== KEY INDICATORS DIO ERROR ==========');
        print('Error Type: ${e.type}');
        print('Error Message: ${e.message}');
        print('URL: ${e.requestOptions.uri}');
        print('Method: ${e.requestOptions.method}');
        print('Status Code: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
        print('==============================================');
      }
      return [];
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('========== KEY INDICATORS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('==================================================');
      }
      return [];
    }
  }

  /// Fetch latest news from the API
  Future<List<LatestNews>> getLatestNews({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final url =
          '${ApiConfig.baseUrl}${ApiEndpoints.latestNews}';

      if (kDebugMode) {
        print('Latest News URL: $url');
        print('Latest News Params: page=$page, limit=$limit');
      }

      final response = await _dio.get(
        url,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      if (kDebugMode) {
        print('Latest News Response Status: ${response.statusCode}');
        print('Latest News Response Data: ${response.data}');
      }

      final responseData = response.data;

      // API response is:
      // {
      //   success: true,
      //   message: "...",
      //   count: 3,
      //   data: [...]
      // }

      if (responseData is Map<String, dynamic>) {
        final success = responseData['success'] == true;

        if (success) {
          final newsData = responseData['data'];

          if (newsData is List) {
            final newsList = newsData
                .map(
                  (item) => LatestNews.fromJson(
                Map<String, dynamic>.from(item),
              ),
            )
                .toList();

            if (kDebugMode) {
              print(
                'Latest News: Successfully parsed ${newsList.length} items',
              );
            }

            return newsList;
          }
        }
      }

      if (kDebugMode) {
        print('Latest News: Unexpected response format');
        print('Latest News Response Type: ${responseData.runtimeType}');
      }

      return [];
    } on DioException catch (e) {
      if (kDebugMode) {
        print('========== LATEST NEWS DIO ERROR ==========');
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
        print('========== LATEST NEWS UNKNOWN ERROR ==========');
        print('Error: $e');
        print('StackTrace: $stackTrace');
        print('=================================================');
      }

      return [];
    }
  }
}
