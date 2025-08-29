import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/list_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/app_bar_action_widget.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    _initialCall();
    super.initState();
  }

  void _initialCall() {
    context.read<DashboardBloc>().add(DashboardLoadEvent());
    context.read<NotificationCountBloc>().add(NotificationCountLoadEvent());
    context.read<UserInfoBloc>().add(FetchUserInfoEvent());
  }

  AppBar dashboardAppBar() => AppBar(
        backgroundColor: context.colorScheme.surface,
        leading: InkWell(
          onTap: () => context.push('/profile'),
          child: Padding(
            padding: const EdgeInsets.only(left: AppConstants.spacing10, top: AppConstants.spacing5, bottom: AppConstants.spacing5),
            child: BlocBuilder<UserInfoBloc, UserInfoState>(
              builder: (context, state) {
                if (state is UserInfoLoading) {
                  return LoadingAnimationWidget.beat(
                    color: context.colorScheme.primaryFixed,
                    size: AppConstants.size10,
                  );
                } else if (state is UserInfoLoaded) {
                  final imageUrl = state.userInfo.profileImage;
                  final name = state.userInfo.name;
                  if (imageUrl != '') {
                    return CustomCircularAvatar(url: imageUrl, name: name);
                  }
                }
                return Padding(
                  padding: const EdgeInsets.all(3),
                  child: Image.asset(
                    'assets/images/profile-pic.png',
                  ),
                );
              },
            ),
          ),
        ),
        titleSpacing: 5,
        title: BlocBuilder<UserInfoBloc, UserInfoState>(
          builder: (context, state) {
            if (state is UserInfoLoaded) {
              return RichText(
                text: TextSpan(
                    text: 'Hey! ${state.userInfo.name}\n',
                    style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                          text: StringConstants.welcomeBack,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontSize: AppConstants.fontSize9,
                          )),
                    ]),
              );
            } else {
              return Container();
            }
          },
        ),
        actions: const [AppBarActionWidget()],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: dashboardAppBar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10, horizontal: AppConstants.spacing15),
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                if (state is DashboardError) {
                  return Center(
                    child: SizedBox(
                      height: context.height * .80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            StringConstants.wentWrong,
                            style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Gap(AppConstants.spacing15),
                          Text(
                            StringConstants.unknownError,
                            style: context.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is DashboardLoaded) {
                  return Column(
                    children: [
                      Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                              onTap: () {
                                GoRouter.of(context).push(AppRoute.newsAndTips);
                              },
                              child: Text(
                                'View more',
                                style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.primaryFixed, fontWeight: FontWeight.bold),
                              ))),
                      const Gap(AppConstants.spacing10),
                      ListWidget(list: state.newsList, title: 'Organization News', isNews: true),
                      const Gap(AppConstants.spacing30),
                      ListWidget(list: state.tipsList, title: 'Tips For You', isNews: false),
                    ],
                  );
                } else {
                  return SizedBox(
                    height: context.height * .80,
                    child: const Loader(),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
