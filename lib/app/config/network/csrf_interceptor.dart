import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';

/// Adds the headers Django's CSRF middleware expects from a normal browser
/// session:
///  - a `Referer` header matching the request host (required on HTTPS), and
///  - an `X-CSRFToken` header echoing the `csrftoken` cookie issued by the
///    server (stored in the shared [cookieJar] by CookieManager).
class CsrfInterceptor extends Interceptor {
  CsrfInterceptor({required this.cookieJar});

  final CookieJar cookieJar;

  static const _csrfCookieName = 'csrftoken';
  static const _safeMethods = {'GET', 'HEAD', 'OPTIONS', 'TRACE'};

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (!_safeMethods.contains(options.method.toUpperCase())) {
        final uri = options.uri;

        // Django rejects state-changing HTTPS requests that carry no (or a
        // mismatched) Referer header.
        options.headers['Referer'] = '${uri.scheme}://${uri.authority}/';

        final cookies = await cookieJar.loadForRequest(uri);
        final csrfToken = cookies
            .where((cookie) => cookie.name == _csrfCookieName)
            .map((cookie) => cookie.value)
            .firstOrNull;

        if (csrfToken != null) {
          options.headers['X-CSRFToken'] = csrfToken;
        }
      }
    } catch (e, stackTrace) {
      // Never block the request because of header preparation.
      print('❌ CSRF INTERCEPTOR ERROR');
      print('Error: $e');
      print('StackTrace: $stackTrace');
    }

    handler.next(options);
  }
}
