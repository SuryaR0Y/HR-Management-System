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
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.appBarTitle,
          style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary),
        ),
        leading: widget.isBack
            ? GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 10),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 28,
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
                        Text(widget.pageTitle, style: context.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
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
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Date : ',
                                            style: context.textTheme.titleSmall
                                                ?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            ' ${widget.date}',
                                            style: context.textTheme.titleSmall
                                                ?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                      const Gap(5),
                                      Row(
                                        children: [
                                          Flexible(
                                            child: SelectableText(
                                              'Title  :  ${widget.title}',
                                              style: context.textTheme.titleSmall
                                                  ?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Gap(10),
                                      const Divider(
                                        thickness: 0.5,
                                        color: ColorPalette.label,
                                      ),
                                      const Gap(5),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                            decoration: const BoxDecoration(border: Border(left: BorderSide(color: ColorPalette.label, width: 5))),
                                            child: _isLoading
                                                ? Center(
                                                    child: LoadingAnimationWidget.staggeredDotsWave(color: context.colorScheme.primary, size: 30))
                                                : SizedBox(
                                                    height: MediaQuery.of(context).size.height / 5, child: WebViewWidget(controller: webController))),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 14),
                                      decoration: const BoxDecoration(border: Border(top: BorderSide(color: ColorPalette.label, width: 0.6))),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '- ${widget.createdBy}',
                                            style: context.textTheme.labelSmall!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal,
                                              fontStyle: FontStyle.italic,
                                              color: context.colorScheme.primary,
                                            ),
                                          ),
                                          Text(
                                            '(${widget.designation})',
                                            style: context.textTheme.labelMedium,
                                          )
                                        ],
                                      ),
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
