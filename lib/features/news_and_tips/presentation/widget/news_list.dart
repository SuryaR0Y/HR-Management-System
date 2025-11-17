import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/news/news_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class NewsList extends StatefulWidget {
  const NewsList({super.key});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> with AutomaticKeepAliveClientMixin {
  final PagingController<int, News> _pagingController = PagingController(firstPageKey: 1);
  late final NewsBloc _bloc;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    _bloc = context.read<NewsBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchNewsEvent(pageKey: pageKey));
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocConsumer<NewsBloc, NewsState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is NewsLoaded) {
          final isLastPage = state.isLastPage;
          if (state.pageKey == 1) {
            _pagingController.itemList = [];
          }
          if (isLastPage) {
            _pagingController.appendLastPage(state.items);
          } else {
            final nextPageKey = (_pagingController.nextPageKey ?? 1) + 1;
            _pagingController.appendPage(state.items, nextPageKey);
          }
        } else if (state is NewsError) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
            _bloc.add(const FetchNewsEvent(pageKey: 1));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
            child: PagedListView<int, News>(
              pagingController: _pagingController,
              builderDelegate: _buildDelegate(),
            ),
          ),
        );
      },
    );
  }
}

PagedChildBuilderDelegate<News> _buildDelegate() {
  return PagedChildBuilderDelegate(
    newPageProgressIndicatorBuilder: (context) => LoadingAnimationWidget.beat(
      color: context.colorScheme.primaryFixed,
      size: AppConstants.size24,
    ),
    itemBuilder: (context, item, index) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing10, vertical: AppConstants.spacing5),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) {
                return NewsTipsDetails(
                    id: item.newsId ?? '',
                    isNews: true,
                    appBarTitle: StringConstants.news,
                    pageTitle: StringConstants.organizationNews,
                    title: item.newsTitle ?? '',
                    description: item.newsDescription ?? '',
                    date: Helper.getFormattedDate(item.createdAt ?? ''),
                    createdBy: item.createdBy ?? '',
                    isBack: true);
              },
            ));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Container(
              decoration: BoxDecoration(
                color: context.colorScheme.onSecondary,
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                boxShadow: [
                  BoxShadow(
                    color: ColorPalette.label.withValues(alpha: 0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.newsTitle ?? '',
                    style: context.textTheme.displaySmall?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(AppConstants.spacing10),
                  Text(
                    Helper.removeHtmlTags(item.newsDescription ?? ''),
                    style: context.textTheme.labelMedium?.copyWith(
                      color: ColorPalette.label,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(AppConstants.spacing15),
                  Text(
                    'Posted ${Helper.timeAgo(item.createdAt ?? '')}',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: ColorPalette.label,
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
