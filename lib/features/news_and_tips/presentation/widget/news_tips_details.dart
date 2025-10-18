import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/news/news_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/tips/tips_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsTipsDetails extends StatefulWidget {
  const NewsTipsDetails({
    super.key,
    required this.id,
    required this.isNews,
    required this.title,
    required this.description,
    required this.date,
    required this.isBack,
    required this.pageTitle,
    required this.createdBy,
    required this.appBarTitle,
  });

  final String id;
  final bool isNews;
  final String title;
  final String description;
  final String date;
  final String createdBy;
  final bool isBack;
  final String pageTitle;
  final String appBarTitle;

  @override
  State<NewsTipsDetails> createState() => _NewsTipsDetailsState();
}

class _NewsTipsDetailsState extends State<NewsTipsDetails> {
  final webController = WebViewController();
  bool _isLoading = true;

  late final NewsBloc _newsBloc;
  late final TipsBloc _tipsBloc;

  String createdBy = '';
  String designation = '';

  // @override
  // void initState() {
  //   webController
  //     ..loadHtmlString(widget.description)
  //     ..setJavaScriptMode(JavaScriptMode.unrestricted)
  //     ..setNavigationDelegate(NavigationDelegate(
  //       onPageStarted: (url) {
  //         setState(() => _isLoading = true);
  //       },
  //       onPageFinished: (url) {
  //         setState(() => _isLoading = false);
  //       },
  //     ));

  //   _newsBloc = context.read<NewsBloc>();
  //   _tipsBloc = context.read<TipsBloc>();

  //   widget.isNews ? _newsBloc.add(FetchNewsDetails(newsId: widget.id)) : _tipsBloc.add(FetchTipsDetails(tipsId: widget.id));

  //   super.initState();
  // }

  double _webViewHeight = 100; // default height

  @override
  void initState() {
    super.initState();

    webController
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) => setState(() => _isLoading = true),
        onPageFinished: (url) async {
          setState(() => _isLoading = false);
          // Run JS to get content height in pixels
          final heightStr = await webController.runJavaScriptReturningResult("document.documentElement.scrollHeight");
          if (heightStr != null) {
            final parsedHeight = double.tryParse(heightStr.toString());
            if (parsedHeight != null && mounted) {
              setState(() {
                _webViewHeight = parsedHeight + 20; // padding buffer
              });
            }
          }
        },
      ))
      ..loadHtmlString(widget.description);

    _newsBloc = context.read<NewsBloc>();
    _tipsBloc = context.read<TipsBloc>();

    widget.isNews ? _newsBloc.add(FetchNewsDetails(newsId: widget.id)) : _tipsBloc.add(FetchTipsDetails(tipsId: widget.id));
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
      body: widget.isNews
          ? BlocConsumer<NewsBloc, NewsState>(
              listener: (context, state) {
                if (state is NewsDetailsLoaded) {
                  createdBy = state.items.createdBy ?? '';
                  designation = state.items.designation ?? '';
                }
              },
              builder: (context, state) {
                return _buildDetailsBody(context);
              },
            )
          : BlocConsumer<TipsBloc, TipsState>(
              listener: (context, state) {
                if (state is TipsDetailsLoaded) {
                  createdBy = state.items.createdBy ?? '';
                  designation = state.items.designation ?? '';
                }
              },
              builder: (context, state) {
                return _buildDetailsBody(context);
              },
            ),
    );
  }

  Widget _buildDetailsBody(BuildContext context) {
    return Row(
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
                                            height: _webViewHeight,
                                            width: double.infinity,
                                            child: WebViewWidget(controller: webController)),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '- $createdBy',
                                        style: context.textTheme.labelSmall?.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                          color: context.colorScheme.onPrimary,
                                        ),
                                      ),
                                      Text(
                                        '($designation)',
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
    );
  }
}
