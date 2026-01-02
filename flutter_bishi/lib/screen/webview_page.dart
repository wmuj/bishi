import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

class WebViewPage extends StatefulWidget {
  final String url;
  final String title;

  const WebViewPage({super.key, required this.url, required this.title});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _controller;
  bool _hasShownError = false;

  @override
  void initState() {
    super.initState();

    // 按照官方文档创建 WebViewController
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is AndroidWebViewPlatform) {
      params = AndroidWebViewControllerCreationParams();
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final controller = WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final uri = Uri.parse(request.url);
            // 拦截特殊协议：tel, mailto, weixin, alipays 等
            if (!uri.scheme.startsWith('http')) {
              _handleSpecialScheme(uri);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageStarted: (url) {
            debugPrint('🚀 Page started: $url');
            _hasShownError = false;
          },
          onPageFinished: (url) {
            debugPrint('✅ Page finished: $url');
          },
          onWebResourceError: (error) {
            debugPrint('❌ Error: ${error.description}');
            if (error.isForMainFrame == true && !_hasShownError) {
              _hasShownError = true;
              _showNetworkError();
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));

    // Android 特定配置：修复 ERR_CACHE_MISS
    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      final androidController = controller.platform as AndroidWebViewController;

      androidController.setMediaPlaybackRequiresUserGesture(false);
    }

    _controller = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }

  void _handleSpecialScheme(Uri uri) async {
    debugPrint('🔗 Special scheme detected: ${uri.scheme}');
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint('⚠️ Cannot launch URL: $uri');
      }
    } catch (e) {
      debugPrint('❌ Failed to launch URL: $e');
    }
  }

  void _showNetworkError() {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('页面无法访问'),
        content: const Text(
          '当前网络环境可能无法访问该页面。\n'
          '如果是海外网站,请开启 VPN 或切换网络后重试。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('知道了'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
