import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PolicyWebview extends StatefulWidget {
  const PolicyWebview({super.key, required this.url});

  final String url;

  @override
  State<PolicyWebview> createState() => _PolicyWebviewState();
}

class _PolicyWebviewState extends State<PolicyWebview> {
  final webController = WebViewController();
  @override
  void initState() {
    super.initState();
    webController.loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title: Text(
          'Terms & Conditions',
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        leading: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 10),
              child: Icon(
                Icons.arrow_back,
                size: 28,
                color: context.colorScheme.onPrimary,
              ),
            )),
      ),
      body: WebViewWidget(controller: webController),
    );
  }
}
