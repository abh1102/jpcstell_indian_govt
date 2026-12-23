import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jpcstell/app/services/report_service.dart';

class _ResponseAdapter implements HttpClientAdapter {
  final int status;
  final Object body;
  RequestOptions? request;
  _ResponseAdapter(this.status, this.body);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('requests reports directly for the user and parses the list', () async {
    final adapter = _ResponseAdapter(200, {
      'status': true,
      'data': [
        {
          'id': '12',
          'title': 'Annual Statistics',
          'pdf': 'https://example.com/a.pdf?x=1',
        },
      ],
    });
    final dio = Dio()..httpClientAdapter = adapter;
    final reports = await ReportService(dio: dio).fetchReportsForUser(738);
    expect(adapter.request?.data, {'user_id': 738});
    expect(adapter.request?.method, 'POST');
    expect(reports.single.fileType, 'PDF');
    expect(reports.single.id, 12);
  });

  test('server errors are surfaced to the UI', () async {
    final dio = Dio()
      ..httpClientAdapter = _ResponseAdapter(500, {'status': false});
    await expectLater(
      ReportService(dio: dio).fetchReportsForUser(738),
      throwsA(isA<ReportApiException>()),
    );
  });
}
