import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/core/utils/helper.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification/notification_bloc.dart';
import 'package:hrmware/features/leaves/presentation/screens/leave_details_screen.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_tips_details.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loader_overlay/loader_overlay.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final PagingController<int, Notifications> _pagingController = PagingController(firstPageKey: 1);
  late final NotificationBloc _bloc;

  @override
  void initState() {
    _bloc = context.read<NotificationBloc>();

    _pagingController.addPageRequestListener((pageKey) {
      _bloc.add(FetchNotificationListEvent(pageKey: pageKey));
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
    return SafeArea(
      child: Scaffold(
          backgroundColor: context.colorScheme.surface,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: context.colorScheme.onSecondary,
            leading: InkWell(
                onTap: () {
                  GoRouter.of(context).push(AppRoute.root);
                },
                child: Icon(
                  Icons.arrow_back,
                  color: context.colorScheme.onPrimary,
                )),
            title: Text(
              StringConstants.notifications,
              style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                    child: BlocConsumer<NotificationBloc, NotificationState>(
                  listener: (context, state) {
                    if (state is NotificationLoaded) {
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
                    } else if (state is NotificationError) {
                      _pagingController.error = state.message;
                    } else if (state is MarkAllReadLoaded) {
                      context.loaderOverlay.hide();
                      context.showSnackBar(state.message ?? StringConstants.wentWrong);
                    }
                  },
                  builder: (context, state) => RefreshIndicator(
                    onRefresh: () async {
                      _pagingController.refresh();
                      _bloc.add(const FetchNotificationListEvent(pageKey: 1));
                    },
                    child: PagedListView(
                        pagingController: _pagingController,
                        builderDelegate: PagedChildBuilderDelegate<Notifications>(
                          firstPageProgressIndicatorBuilder: (context) => Loader(color: context.colorScheme.onPrimary),
                          newPageProgressIndicatorBuilder: (context) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                            child: Loader(color: context.colorScheme.onPrimary),
                          ),
                          itemBuilder: (context, item, index) => GestureDetector(
                            onTap: () {
                              if (item.entity == 'leave') {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) {
                                    return LeaveDetailsScreen(
                                      leaveApplicationId: item.entityId ?? '',
                                      isBack: true,
                                    );
                                  },
                                ));
                              } else if (item.entity == 'organization_tips') {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) {
                                    return NewsTipsDetails(
                                        id: item.entityId ?? '',
                                        isNews: item.entity == 'organization_news' ? true : false,
                                        appBarTitle: StringConstants.tips,
                                        pageTitle: StringConstants.organizationTips,
                                        isBack: true);
                                  },
                                ));
                              } else if (item.entity == 'organization_news') {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) {
                                    return NewsTipsDetails(
                                        id: item.entityId ?? '',
                                        isNews: item.entity == 'organization_news' ? true : false,
                                        appBarTitle: StringConstants.news,
                                        pageTitle: StringConstants.organizationNews,
                                        isBack: true);
                                  },
                                ));
                              } else if (item.entity == 'policy_update') {}
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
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
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      item.entity == 'leave'
                                          ? Icons.calendar_month_outlined
                                          : item.entity == 'organization_tips'
                                              ? Icons.tips_and_updates_outlined
                                              : item.entity == 'policy_update'
                                                  ? Icons.policy_outlined
                                                  : item.entity == 'organization_news'
                                                      ? Icons.announcement_outlined
                                                      : item.entity == 'birthday_wish'
                                                          ? Icons.cake_outlined
                                                          : item.entity == 'candidate_approval'
                                                              ? Icons.verified_user
                                                              : item.entity == 'candidate_added'
                                                                  ? Icons.group_add
                                                                  : Icons.group,
                                      color: context.colorScheme.primary,
                                    ),
                                    const Gap(AppConstants.spacing10),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.notificationTitle.toString(),
                                            style: context.textTheme.displaySmall?.copyWith(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const Gap(AppConstants.spacing15),
                                          Text(
                                            item.notificationText.toString(),
                                            style: context.textTheme.labelMedium?.copyWith(
                                              color: ColorPalette.label,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const Gap(AppConstants.spacing10),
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
                                    item.read == 0
                                        ? Container(
                                            decoration: BoxDecoration(color: context.colorScheme.primary, shape: BoxShape.circle),
                                            padding: const EdgeInsets.all(4),
                                            child: const SizedBox(),
                                          )
                                        : const SizedBox()
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )),
                  ),
                )),
                CustomButton(
                  color: context.colorScheme.primary,
                  onPressed: () {
                    context.loaderOverlay.show();
                    context.read<NotificationBloc>().add(MarkAllReadEvent());
                    Future.delayed(
                      const Duration(seconds: 2),
                      () {
                        // ignore: use_build_context_synchronously
                        context.loaderOverlay.hide();
                      },
                    );
                  },
                  title: 'Mark All Read',
                  titleSize: AppConstants.fontSize12,
                ),
              ],
            ),
          )),
    );
  }
}
