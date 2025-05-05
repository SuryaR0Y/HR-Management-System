import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/image_path.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification/notification_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/widget/custom_button.dart';
import 'package:hrmware/widget/custom_list_tile.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AppBarActionWidget extends StatefulWidget {
  const AppBarActionWidget({super.key});

  @override
  State<AppBarActionWidget> createState() => _AppBarActionWidgetState();
}

class _AppBarActionWidgetState extends State<AppBarActionWidget> {
  final PagingController<int, Notifications> _pagingController =
      PagingController(firstPageKey: 1);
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

  Widget _showNotification(BuildContext context) {
    final TextStyle dateTimeStyle =
        TextStyle(fontSize: 8, color: context.colorScheme.primaryFixed);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
      child: Dialog(
        alignment: Alignment.topRight,
        backgroundColor: context.colorScheme.primary,
        shape: const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(AppConstants.spacing10))),
        insetPadding: const EdgeInsets.only(right: 50, top: 50, left: 15),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.8,
            maxHeight: MediaQuery.of(context).size.height * 0.7,
          ),
          child: Padding(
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
                        final nextPageKey =
                            (_pagingController.nextPageKey ?? 1) + 1;
                        _pagingController.appendPage(state.items, nextPageKey);
                      }
                    } else if (state is NotificationError) {
                      _pagingController.error = state.message;
                    } else if (state is MarkAllReadLoaded) {
                      context.loaderOverlay.hide();
                    }
                  },
                  builder: (context, state) => RefreshIndicator(
                    onRefresh: () async {
                      _pagingController.refresh();
                    },
                    child: PagedListView(
                        pagingController: _pagingController,
                        builderDelegate:
                            PagedChildBuilderDelegate<Notifications>(
                          firstPageProgressIndicatorBuilder: (context) =>
                              Loader(color: context.colorScheme.onPrimary),
                          newPageProgressIndicatorBuilder: (context) => Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppConstants.spacing5),
                            child: Loader(color: context.colorScheme.onPrimary),
                          ),
                          itemBuilder: (context, item, index) =>
                              CustomListTile.withCard(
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
                                Text(item.formattedDate.toString(),
                                    style: dateTimeStyle),
                                Text(item.formattedTime.toString(),
                                    style: dateTimeStyle)
                              ],
                            ),
                          ),
                        )),
                  ),
                )),
                //   CustomButton(
                //   color: context.colorScheme.secondary,
                //   onPressed: () {},
                //   title: 'Check All Notification',
                //   titleSize: AppConstants.fontSize12,
                // ),
                const Gap(AppConstants.spacing10),
                CustomButton(
                  color: context.colorScheme.primaryFixed,
                  onPressed: () {
                    context.loaderOverlay.show();
                    context.read<NotificationBloc>().add(MarkAllReadEvent());
                  },
                  title: 'Mark All Read',
                  titleSize: AppConstants.fontSize12,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: AppConstants.spacing40, right: AppConstants.spacing15),
      child: badges.Badge(
        onTap: null,
        badgeStyle:
            badges.BadgeStyle(badgeColor: context.colorScheme.primaryFixed),
        badgeContent:
            BlocBuilder<NotificationCountBloc, NotificationCountState>(
          builder: (context, state) {
            if (state is NotificationCountLoading) {
              return LoadingAnimationWidget.beat(
                color: context.colorScheme.onPrimary,
                size: AppConstants.size10,
              );
            } else {
              return Text(
                (state as NotificationCount).count.toString(),
                style: TextStyle(
                    color: context.colorScheme.onPrimary,
                    fontSize: AppConstants.fontSize9),
              );
            }
          },
        ),
        child: InkWell(
          onTap: () => showDialog(
            context: context,
            builder: (context) => _showNotification(context),
          ),
          child: SvgPicture.asset(ImagePath.notificationImg,
              width: AppConstants.size24, height: AppConstants.size24),
        ),
      ),
    );
  }
}
