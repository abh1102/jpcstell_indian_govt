import 'package:dio/dio.dart';

import '../../model/send_otp_response.dart';
import '../config/api_config.dart';
import '../config/network/api_client.dart';
import '../config/network/api_endpoints.dart';

class OtpService {
  final Dio _dio = ApiClient().dio;

  Future<SendOtpResponse> sendOtp(String email) async {
    try {
      print('OTP URL: ${ApiConfig.baseUrl}${ApiEndpoints.sendOtp}');
      print('OTP Email: $email');

      final response = await _dio.get(
        '${ApiConfig.baseUrl}${ApiEndpoints.sendOtp}',
        queryParameters: {
          'email': email,
        },
      );

      print('OTP Response Status: ${response.statusCode}');
      print('OTP Response Data: ${response.data}');

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return SendOtpResponse.fromJson(data);
      }

      print('OTP Error: Unexpected response format');
      print('OTP Response Type: ${data.runtimeType}');

      throw Exception('Unexpected response format');
    } on DioException catch (e) {
      print('========== OTP DIO ERROR ==========');
      print('OTP Error Type: ${e.type}');
      print('OTP Error Message: ${e.message}');
      print('OTP URL: ${e.requestOptions.uri}');
      print('OTP Method: ${e.requestOptions.method}');
      print('OTP Status Code: ${e.response?.statusCode}');
      print('OTP Response Data: ${e.response?.data}');
      print('OTP Response Headers: ${e.response?.headers}');
      print('===================================');

      rethrow;
    } catch (e, stackTrace) {
      print('========== OTP UNKNOWN ERROR ==========');
      print('OTP Error: $e');
      print('OTP StackTrace: $stackTrace');
      print('=======================================');

      rethrow;
    }
  }
}
