import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsTipsDetails extends StatefulWidget {
  const NewsTipsDetails(
      {super.key,
      required this.title,
      required this.description,
      required this.date,
      required this.isBack,
      required this.pageTitle,
      required this.createdBy,
      required this.designation,
      required this.appBarTitle});

  final String title;
  final String description;
  final String date;
  final String createdBy;
  final String designation;
  final bool isBack;
  final String pageTitle;
  final String appBarTitle;

  @override
  State<NewsTipsDetails> createState() => _NewsTipsDetailsState();
}

class _NewsTipsDetailsState extends State<NewsTipsDetails> {
  final webController = WebViewController();
  bool _isLoading = true;

  @override
  void initState() {
    webController
      ..loadHtmlString(widget.description)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) {
          setState(() => _isLoading = true);
        },
        onPageFinished: (url) {
          setState(() => _isLoading = false);
        },
      ));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.colorScheme.onSecondary,
        title: Text(
          widget.appBarTitle,
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
        leading: widget.isBack
            ? GestureDetector(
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
                ))
            : const SizedBox(),
      ),
      body: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SelectableText(
                                        widget.title,
                                        style:
                                            context.textTheme.titleLarge?.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                                      ),
                                      const Gap(5),
                                      SelectableText(
                                        'Posted on : ${widget.date}',
                                        style: context.textTheme.titleSmall?.copyWith(color: ColorPalette.label),
                                      ),
                                      const Gap(10),
                                      _isLoading
                                          ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: context.colorScheme.primary, size: 30))
                                          : Container(
                                              color: context.colorScheme.surface,
                                              height: MediaQuery.of(context).size.height / 5,
                                              child: WebViewWidget(controller: webController)),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '- ${widget.createdBy}',
                                          style: context.textTheme.labelSmall?.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            fontStyle: FontStyle.italic,
                                            color: context.colorScheme.onPrimary,
                                          ),
                                        ),
                                        Text(
                                          '(${widget.designation})',
                                          style: context.textTheme.labelMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Gap(20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
