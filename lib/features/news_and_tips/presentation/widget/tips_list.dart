import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/news_and_tips/domain/entities/tips.dart';
import 'package:hrmware/features/news_and_tips/presentation/blocs/tips/tips_bloc.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class TipsList extends StatefulWidget {
  const TipsList({super.key});

  @override
  State<TipsList> createState() => _TipsListState();
}

class _TipsListState extends State<TipsList> with AutomaticKeepAliveClientMixin {
  final PagingController<int, Tips> _pagingController = PagingController(firstPageKey: 1);
  late final TipsBloc _bloc;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    _bloc = context.read<TipsBloc>();
    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchTipsEvent(pageKey: pageKey));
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
    return BlocConsumer<TipsBloc, TipsState>(
      bloc: _bloc,
      listener: (context, state) {
        if (state is TipsLoaded) {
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
        } else if (state is TipsError) {
          _pagingController.error = state.message;
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
            _bloc.add(const FetchTipsEvent(pageKey: 1));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10),
            child: PagedListView<int, Tips>(
              pagingController: _pagingController,
              builderDelegate: _buildDelegate(),
            ),
          ),
        );
      },
    );
  }
}

PagedChildBuilderDelegate<Tips> _buildDelegate() {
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
                    id: item.tipsId ?? '',
                    isNews: false,
                    appBarTitle: StringConstants.tips,
                    pageTitle: StringConstants.organizationTips,
                    title: item.tipsTitle ?? '',
                    description: item.tipsDescription ?? '',
                    date: Helper.getFormattedDate(item.createdAt ?? ''),
                    createdBy: item.createdBy ?? '',
                    isBack: true);
              },
            ));
          },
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
                  item.tipsTitle ?? '',
                  style: context.textTheme.displaySmall?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(AppConstants.spacing10),
                Text(
                  Helper.removeHtmlTags(item.tipsDescription ?? ''),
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
      );
    },
  );
}
