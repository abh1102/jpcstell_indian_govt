import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';


import '../../../core/constants/app_colors.dart';

class LatestNewsWebView extends StatefulWidget {
  final String title;
  final String url;

  const LatestNewsWebView({
    super.key,
    required this.title,
    required this.url,
  });

  @override
  State<LatestNewsWebView> createState() => _LatestNewsWebViewState();
}

class _LatestNewsWebViewState extends State<LatestNewsWebView> {
  late final WebViewController _webViewController;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (_) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (error) {
            debugPrint(
              'WebView Error: ${error.description}',
            );
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(
            controller: _webViewController,
          ),

          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryDark,
              ),
            ),
        ],
      ),
    );
  }
}