import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';
import 'package:intl/intl.dart';

class NewsListWidget extends StatefulWidget {
  final List<dynamic> list;
  const NewsListWidget({super.key, required this.list});

  @override
  State<NewsListWidget> createState() => _NewsListWidgetState();
}

class _NewsListWidgetState extends State<NewsListWidget> {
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
    getAccessToken();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return widget.list.isNotEmpty
            ? ListView.builder(
                itemCount: widget.list.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return NewsItemWidget(item: widget.list[index], token: token);
                },
              )
            : Text(StringConstants.noItem, style: context.textTheme.bodySmall!.copyWith(color: context.colorScheme.surface));
      },
    );
  }
}

class NewsItemWidget extends StatefulWidget {
  final dynamic item;
  final String token;
  const NewsItemWidget({super.key, required this.item, required this.token});

  @override
  State<NewsItemWidget> createState() => _NewsItemWidgetState();
}

class _NewsItemWidgetState extends State<NewsItemWidget> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    DateTime dateTime;
    try {
      dateTime = DateTime.parse(item.updatedAt);
    } catch (_) {
      dateTime = DateTime.now();
    }
    final month = DateFormat('MMMM').format(dateTime);
    final day = DateFormat('dd').format(dateTime);
    final year = dateTime.year;

    final description = Helper.removeHtmlTags(item.newsDescription ?? 'N/A');

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return NewsTipsDetails(
                id: item.newsId,
                isNews: true,
                appBarTitle: StringConstants.news,
                pageTitle: StringConstants.organizationNews,
                imageUrl: item.newsImage,
                title: item.newsTitle ?? '',
                description: item.newsDescription ?? '',
                date: Helper.getFormattedDate(item.createdAt ?? ''),
                createdBy: item.createdBy ?? '',
                isBack: true,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Container(
          decoration: BoxDecoration(
            color: context.colorScheme.onSecondary,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            boxShadow: [BoxShadow(color: ColorPalette.label.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (item.newsImage != null)
                ClipRRect(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                  child: SizedBox(
                    width: double.infinity,
                    height: 160,
                    child: Image.network(
                      item.newsImage,
                      headers: {'Authorization': 'Bearer ${widget.token}'},
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset('assets/images/no-image-placeholder.jpeg', fit: BoxFit.fill);
                      },
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('$month ', style: context.textTheme.labelSmall?.copyWith(color: ColorPalette.label)),
                        Text('$day, ', style: context.textTheme.labelSmall?.copyWith(color: ColorPalette.label)),
                        Text('$year', style: context.textTheme.labelSmall?.copyWith(color: ColorPalette.label)),
                      ],
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(item.newsTitle ?? '', style: context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const Gap(AppConstants.spacing5),
                    Text(
                      description,
                      style: context.textTheme.bodyMedium?.copyWith(color: ColorPalette.label),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    const Gap(AppConstants.spacing5),
                    Text(StringConstants.readMore, style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.primary)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
