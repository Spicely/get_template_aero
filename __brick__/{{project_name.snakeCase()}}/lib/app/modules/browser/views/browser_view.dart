import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../data/theme/theme_custom.dart';
import '../controllers/browser_controller.dart';

/////////////////////////////////////////////////////////////////////////
///
/// All rights reserved.
///
/// author: Spicely
///
/// Summary: webview
///
/// Date: 2024年11月30日 02:04:40 Saturday
///
//////////////////////////////////////////////////////////////////////////

class BrowserView extends ConsumerWidget {
  final String url;
  final String title;

  const BrowserView({super.key, required this.url, required this.title});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final params = (url: url, title: title);
    final progressValue = ref.watch(browserControllerProvider(params));
    final webViewController = ref.read(browserControllerProvider(params).notifier).webViewController;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: Column(
        children: [
          progressValue > 0 && progressValue < 1
              ? LinearProgressIndicator(
                  value: progressValue,
                  minHeight: 2,
                  backgroundColor: context.eTheme.subColor,
                  valueColor: AlwaysStoppedAnimation(Theme.of(context).primaryColor),
                )
              : Container(),
          Expanded(
            child: WebViewWidget(controller: webViewController),
          ),
        ],
      ),
    );
  }
}
