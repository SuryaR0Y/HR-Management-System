import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/image_path.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/domain/entities/notifications.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification/notification_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AppBarActionWidget extends StatefulWidget {
  const AppBarActionWidget({super.key});

  @override
  State<AppBarActionWidget> createState() => _AppBarActionWidgetState();
}

class _AppBarActionWidgetState extends State<AppBarActionWidget> {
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
    return Padding(
      padding: const EdgeInsets.only(left: AppConstants.spacing40, right: AppConstants.spacing15),
      child: badges.Badge(
        onTap: null,
        badgeStyle: const badges.BadgeStyle(badgeColor: ColorPalette.iconContainer),
        badgeContent: BlocBuilder<NotificationCountBloc, NotificationCountState>(
          builder: (context, state) {
            if (state is NotificationCountLoading) {
              return LoadingAnimationWidget.beat(
                color: context.colorScheme.onPrimary,
                size: AppConstants.size10,
              );
            } else {
              return Text(
                (state as NotificationCount).count.toString(),
                style: TextStyle(color: context.colorScheme.onPrimary, fontSize: AppConstants.fontSize9),
              );
            }
          },
        ),
        child: InkWell(
          onTap: () {
            GoRouter.of(context).go(AppRoute.notifications);
          },
          child: SvgPicture.asset(ImagePath.notificationImg, width: AppConstants.size24, height: AppConstants.size24),
        ),
      ),
    );
  }
}
