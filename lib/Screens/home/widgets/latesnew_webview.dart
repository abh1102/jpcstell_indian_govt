import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../../../app/config/api_config.dart';

class LatestNewsWebView extends StatefulWidget {
  final String title;
  final String url;

  const LatestNewsWebView({super.key, required this.title, required this.url});

  @override
  State<LatestNewsWebView> createState() => _LatestNewsWebViewState();
}

class _LatestNewsWebViewState extends State<LatestNewsWebView> {
  WebViewController? _webViewController;
  String? _error;
  Uri? get _uri {
    final parsed = Uri.tryParse(widget.url);
    return parsed == null
        ? null
        : Uri.parse(ApiConfig.baseUrl).resolveUri(parsed);
  }

  bool get _isPdf => _uri?.path.toLowerCase().endsWith('.pdf') ?? false;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    if (_isPdf) {
      _openPdf();
      return;
    }
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (!mounted) return;
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (_) {
            if (!mounted) return;
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (error) {
            debugPrint('WebView Error: ${error.description}');
          },
        ),
      )
      ..loadRequest(_uri!);
  }

  Future<void> _openPdf() async {
    final uri = _uri;
    try {
      if (uri == null ||
          !['http', 'https'].contains(uri.scheme) ||
          !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        throw StateError('Unable to open PDF');
      }
      if (mounted) setState(() => _isLoading = false);
    } catch (_) {
      if (mounted)
        setState(() {
          _isLoading = false;
          _error = 'Unable to open this PDF.';
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: Stack(
        children: [
          if (_isPdf)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_error ?? 'Open this PDF in your browser'),
                  TextButton(
                    onPressed: _openPdf,
                    child: const Text('Open PDF'),
                  ),
                ],
              ),
            )
          else if (_webViewController != null)
            WebViewWidget(controller: _webViewController!),

          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            ),
        ],
      ),
    );
  }
}
