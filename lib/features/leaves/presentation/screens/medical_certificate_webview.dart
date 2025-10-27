import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MedicalCertificateWebview extends StatefulWidget {
  const MedicalCertificateWebview({super.key, required this.url});

  final String url;

  @override
  State<MedicalCertificateWebview> createState() => _MedicalCertificateWebviewState();
}

class _MedicalCertificateWebviewState extends State<MedicalCertificateWebview> {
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
          'Medical Certificate',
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
