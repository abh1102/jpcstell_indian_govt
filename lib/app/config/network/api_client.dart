import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';

import '../api_config.dart';
import 'csrf_interceptor.dart';

class ApiClient {
  // Shared across all ApiClient instances so the OTP request and the Register
  // request reuse the same session cookies (e.g. Django's csrftoken).
  static final CookieJar cookieJar = CookieJar();

  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      CsrfInterceptor(cookieJar: cookieJar),
    );

    dio.interceptors.add(
      CookieManager(cookieJar),
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
  }
}
