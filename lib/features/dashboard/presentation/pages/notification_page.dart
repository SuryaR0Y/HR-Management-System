import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification/notification_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../../widget/custom_list_tile.dart';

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
    final TextStyle dateTimeStyle = TextStyle(fontSize: 8, color: context.colorScheme.primaryFixed);
    return Scaffold(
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
                  },
                  child: PagedListView(
                      pagingController: _pagingController,
                      builderDelegate: PagedChildBuilderDelegate<Notifications>(
                        firstPageProgressIndicatorBuilder: (context) => Loader(color: context.colorScheme.onPrimary),
                        newPageProgressIndicatorBuilder: (context) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing5),
                          child: Loader(color: context.colorScheme.onPrimary),
                        ),
                        itemBuilder: (context, item, index) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: CustomListTile.withCard(
                            titleFontSize: 11,
                            subTitleFontSize: 9,
                            subTitleColor: context.colorScheme.secondary,
                            leading: Icon(
                              Icons.calendar_month,
                              size: AppConstants.size30,
                              color: context.colorScheme.primaryFixed,
                            ),
                            title: item.notificationTitle.toString(),
                            subtitle: item.notificationText.toString(),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(item.formattedDate.toString(), style: dateTimeStyle),
                                Text(item.formattedTime.toString(), style: dateTimeStyle)
                              ],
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
        ));
  }
}
