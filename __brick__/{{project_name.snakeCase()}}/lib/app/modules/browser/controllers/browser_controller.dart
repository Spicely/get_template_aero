import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef BrowserParams = ({String url, String title});

class BrowserController extends Notifier<double> {
  BrowserController(this.params);

  final BrowserParams params;

  late WebViewController webViewController;

  @override
  double build() {
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (!ref.mounted) return;
            loadProgress(progress);
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      );

    if (params.url.isNotEmpty) {
      loadHtmlAction();
    }

    return 0.0;
  }

  void loadProgress(int value) {
    state = value / 100.0;
  }

  void loadHtmlAction() {
    webViewController.loadRequest(Uri.parse(params.url));
  }
}

final browserControllerProvider = NotifierProvider.autoDispose.family<BrowserController, double, BrowserParams>(BrowserController.new);
