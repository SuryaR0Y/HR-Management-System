import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/news.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/news/news_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:hrmware/widget/date_box_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class NewsList extends StatefulWidget {
  const NewsList({super.key});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  final PagingController<int, News> _pagingController = PagingController(firstPageKey: 1);
  late final NewsBloc _bloc;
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
    return BlocConsumer<NewsBloc, NewsState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is NewsLoaded) {
          final isLastPage = state.isLastPage;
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
          },
          child: PagedListView<int, News>(
            pagingController: _pagingController,
            builderDelegate: _buildDelegate(),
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
      final dateTime = DateTime.parse(item.updatedAt ?? '');
      final monthShortName = DateFormat('MMM').format(dateTime);
      final day = DateFormat('dd').format(dateTime);

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing10, vertical: AppConstants.spacing5),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) {
                return NewsTipsDetails(
                    appBarTitle: StringConstants.news,
                    pageTitle: StringConstants.organizationNews,
                    title: item.newsTitle ?? '',
                    description: item.newsDescription ?? '',
                    date: Helper.getFormattedDate(item.createdAt ?? ''),
                    createdBy: item.createdBy ?? '',
                    designation: item.designation ?? '',
                    isBack: true);
              },
            ));
          },
          child: CustomListTile(
            background: context.colorScheme.surface,
            leading: DateBoxWidget(
              month: monthShortName,
              date: day,
            ),
            title: item.newsTitle ?? 'N/A',
            subtitle: Helper.removeHtmlTags(item.newsDescription ?? 'N/A'),
            subTitleFontSize: 10,
            titleFontSize: 12,
          ),
        ),
      );
    },
  );
}
