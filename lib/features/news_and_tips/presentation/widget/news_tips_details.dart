import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/news/news_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/tips/tips_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsTipsDetails extends StatefulWidget {
  const NewsTipsDetails({
    super.key,
    required this.id,
    required this.isNews,
    this.imageUrl,
    this.title,
    this.description,
    this.date,
    required this.isBack,
    required this.pageTitle,
    this.createdBy,
    required this.appBarTitle,
  });

  final String id;
  final bool isNews;
  final String? imageUrl;
  final String? title;
  final String? description;
  final String? date;
  final String? createdBy;
  final bool isBack;
  final String pageTitle;
  final String appBarTitle;

  @override
  State<NewsTipsDetails> createState() => _NewsTipsDetailsState();
}

class _NewsTipsDetailsState extends State<NewsTipsDetails> {
  final webController = WebViewController();
  bool _isLoading = true;
  bool _isImageLoading = true;

  late final NewsBloc _newsBloc;
  late final TipsBloc _tipsBloc;

  String title = '';
  String createdAt = '';
  String description = '';
  String createdBy = '';
  String designation = '';

  double _webViewHeight = 100; // default height

  final tokenManager = TokenManager();

  String token = '';

  getAccessToken() async {
    final t = await tokenManager.token ?? '';
    if (mounted) {
      setState(() {
        token = t;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    _newsBloc = context.read<NewsBloc>();
    _tipsBloc = context.read<TipsBloc>();

    getAccessToken();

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
                  child: Icon(Icons.arrow_back, size: 28, color: context.colorScheme.onPrimary),
                ),
              )
            : const SizedBox(),
      ),
      body: widget.isNews
          ? BlocConsumer<NewsBloc, NewsState>(
              listener: (context, state) {
                if (state is NewsDetailsLoaded) {
                  title = state.items.newsTitle ?? '';
                  createdAt = state.items.createdAt ?? '';
                  description = state.items.newsDescription ?? '';
                  createdBy = state.items.createdBy ?? '';
                  designation = state.items.designation ?? '';

                  if (widget.imageUrl == null || widget.imageUrl!.isEmpty) {
                    _isImageLoading = false;
                  }

                  webController
                    ..setJavaScriptMode(JavaScriptMode.unrestricted)
                    ..setNavigationDelegate(
                      NavigationDelegate(
                        onPageStarted: (url) => setState(() => _isLoading = true),
                        onPageFinished: (url) async {
                          setState(() => _isLoading = false);
                          // Run JS to get content height in pixels
                          final heightStr = await webController.runJavaScriptReturningResult("document.documentElement.scrollHeight");

                          final parsedHeight = double.tryParse(heightStr.toString());
                          if (parsedHeight != null && mounted) {
                            setState(() {
                              _webViewHeight = parsedHeight / 4;
                            });
                          }
                        },
                      ),
                    )
                    ..loadHtmlString(description);
                }
              },
              builder: (context, state) {
                return _buildDetailsBody(context);
              },
            )
          : BlocConsumer<TipsBloc, TipsState>(
              listener: (context, state) {
                if (state is TipsDetailsLoaded) {
                  title = state.items.tipsTitle ?? '';
                  createdAt = state.items.createdAt ?? '';
                  description = state.items.tipsDescription ?? '';
                  createdBy = state.items.createdBy ?? '';
                  designation = state.items.designation ?? '';

                  webController
                    ..setJavaScriptMode(JavaScriptMode.unrestricted)
                    ..setNavigationDelegate(
                      NavigationDelegate(
                        onPageStarted: (url) => setState(() => _isLoading = true),
                        onPageFinished: (url) async {
                          setState(() => _isLoading = false);
                          // Run JS to get content height in pixels
                          final heightStr = await webController.runJavaScriptReturningResult("document.documentElement.scrollHeight");

                          final parsedHeight = double.tryParse(heightStr.toString());
                          if (parsedHeight != null && mounted) {
                            setState(() {
                              _webViewHeight = parsedHeight;
                            });
                          }
                        },
                      ),
                    )
                    ..loadHtmlString(description);
                }
              },
              builder: (context, state) {
                return _buildDetailsBody(context);
              },
            ),
    );
  }

  Widget _buildDetailsBody(BuildContext context) {
    return SafeArea(
      child: Row(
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
                                        title,
                                        style: context.textTheme.titleLarge?.copyWith(
                                          color: context.colorScheme.onPrimary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Gap(10),
                                      SelectableText(
                                        'Posted on : ${Helper.getFormattedDate(createdAt)}',
                                        style: context.textTheme.titleSmall?.copyWith(color: ColorPalette.label),
                                      ),
                                      const Gap(5),
                                      SelectableText(
                                        'Posted by : $createdBy ($designation)',
                                        style: context.textTheme.titleSmall?.copyWith(color: ColorPalette.label),
                                        maxLines: 2,
                                      ),
                                      if (widget.imageUrl != null && token.isNotEmpty)
                                        SizedBox(
                                          width: double.infinity,
                                          child: Image.network(
                                            widget.imageUrl ?? '',
                                            headers: {'Authorization': 'Bearer $token'},
                                            fit: BoxFit.contain,

                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) {
                                                // Image fully loaded
                                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                                  if (mounted) {
                                                    setState(() {
                                                      _isImageLoading = false;
                                                    });
                                                  }
                                                });
                                                return child;
                                              }
                                              return const SizedBox();
                                            },
                                            errorBuilder: (context, error, stackTrace) {
                                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                                if (mounted) {
                                                  setState(() {
                                                    _isImageLoading = false;
                                                  });
                                                }
                                              });

                                              return Image.asset('assets/images/no-image-placeholder.jpeg', height: 200);
                                            },
                                          ),
                                        ),
                                      _isLoading || _isImageLoading
                                          ? Center(child: LoadingAnimationWidget.staggeredDotsWave(color: context.colorScheme.primary, size: 30))
                                          : Container(
                                              color: context.colorScheme.surface,
                                              height: _webViewHeight,
                                              width: double.infinity,
                                              child: WebViewWidget(controller: webController),
                                            ),
                                    ],
                                  ),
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
