import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HelpWebview extends StatefulWidget {
  const HelpWebview({super.key});

  @override
  State<HelpWebview> createState() => _HelpWebviewState();
}

class _HelpWebviewState extends State<HelpWebview> {
  late WebViewController controller;
  var loadingPercentage = 0;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) {
          setState(() {
            loadingPercentage = 0;
          });
        },
        onProgress: (progress) {
          setState(() {
            loadingPercentage = progress;
          });
        },
        onPageFinished: (url) {
          setState(() {
            loadingPercentage = 100;
          });
        },
      ))
      ..loadRequest(Uri.parse('https://www.hrmware.com/contact'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        title: Text(
          "Help",
          style: context.textTheme.headlineSmall!.copyWith(color: context.colorScheme.primary),
        ),
        leading: InkWell(
            onTap: () => context.pop(true),
            child: Icon(
              Icons.arrow_back_sharp,
              color: context.colorScheme.primary,
            )),
      ),
      body: Stack(children: [
        WebViewWidget(controller: controller),
        loadingPercentage < 100
            ? LinearProgressIndicator(
                color: Colors.green,
                value: loadingPercentage / 100,
              )
            : const SizedBox()
      ]),
    );
  }
}
